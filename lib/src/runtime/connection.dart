/// Bidirectional JSON-RPC 2.0 connection with request correlation,
/// `$/cancel_request` support, timeouts, and structured error mapping.
library;

import 'dart:async';

import 'exceptions.dart';
import 'json_rpc.dart';
import 'json_utils.dart';
import 'transport.dart';

/// Cooperative cancellation token for outgoing and incoming ACP requests.
final class AcpCancelToken {
  bool _isCancelled = false;
  final Completer<void> _completer = Completer<void>();
  final List<void Function()> _listeners = <void Function()>[];

  /// Whether cancellation has been requested.
  bool get isCancelled => _isCancelled;

  /// Completes when [cancel] is invoked.
  Future<void> get onCancelled => _completer.future;

  /// Registers a callback invoked immediately if already cancelled, or once
  /// when [cancel] is called.
  void addListener(void Function() listener) {
    if (_isCancelled) {
      listener();
      return;
    }
    _listeners.add(listener);
  }

  /// Removes a previously registered [listener] to prevent memory retention
  /// when a long-lived token is reused across many requests.
  void removeListener(void Function() listener) {
    _listeners.remove(listener);
  }

  /// Number of currently active listeners (useful for diagnostics and tests).
  int get listenerCount => _listeners.length;

  /// Triggers cancellation. Safe to call multiple times.
  void cancel() {
    if (_isCancelled) return;
    _isCancelled = true;
    if (!_completer.isCompleted) {
      _completer.complete();
    }
    final snapshot = List<void Function()>.of(_listeners);
    _listeners.clear();
    for (final listener in snapshot) {
      try {
        listener();
      } on Object {
        // Never allow a listener exception to break cancellation fan-out.
      }
    }
  }

  /// Throws [AcpCancelledException] if already cancelled.
  void throwIfCancelled() {
    if (_isCancelled) {
      throw const AcpCancelledException();
    }
  }
}

/// Context passed to incoming JSON-RPC request handlers.
final class AcpRequestContext {
  const AcpRequestContext({
    required this.id,
    required this.method,
    required this.cancelToken,
  });

  /// Wire request ID.
  final JsonRpcId id;

  /// Wire method name.
  final String method;

  /// Cancelled automatically if the peer sends `$/cancel_request` for [id].
  final AcpCancelToken cancelToken;
}

/// Handler signature for incoming JSON-RPC requests.
typedef AcpRawRequestHandler =
    FutureOr<Object?> Function(Object? params, AcpRequestContext context);

/// Handler signature for incoming JSON-RPC notifications.
typedef AcpRawNotificationHandler = FutureOr<void> Function(Object? params);

/// Handler signature for unrecognized/extension incoming requests.
typedef AcpUnknownRequestHandler =
    FutureOr<Object?> Function(
      String method,
      Object? params,
      AcpRequestContext context,
    );

/// Handler signature for unrecognized/extension incoming notifications.
typedef AcpUnknownNotificationHandler =
    FutureOr<void> Function(String method, Object? params);

/// Error observer callback for non-fatal connection diagnostics.
typedef AcpConnectionErrorHandler =
    void Function(Object error, StackTrace stackTrace);

/// Bidirectional ACP JSON-RPC 2.0 connection over any [AcpTransport].
final class AcpConnection {
  AcpConnection(
    this.transport, {
    this.defaultTimeout,
    this.onError,
    this.onUnknownRequest,
    this.onUnknownNotification,
  }) {
    _subscription = transport.incoming.listen(
      _onIncoming,
      onError: (Object error, StackTrace stackTrace) {
        onError?.call(error, stackTrace);
      },
      onDone: _onTransportDone,
    );
  }

  /// Standard ACP cancellation notification method.
  static const String cancelRequestMethod = r'$/cancel_request';

  /// Underlying message transport.
  final AcpTransport transport;

  /// Optional default timeout applied to outgoing [sendRequest] calls.
  final Duration? defaultTimeout;

  /// Optional diagnostic observer for background handler / decode errors.
  final AcpConnectionErrorHandler? onError;

  /// Optional fallback handler for incoming requests not registered via
  /// [onRequest] (useful for ACP `_custom/*` extension methods).
  AcpUnknownRequestHandler? onUnknownRequest;

  /// Optional fallback handler for incoming notifications not registered via
  /// [onNotification].
  AcpUnknownNotificationHandler? onUnknownNotification;

  final Map<String, AcpRawRequestHandler> _requestHandlers =
      <String, AcpRawRequestHandler>{};
  final Map<String, AcpRawNotificationHandler> _notificationHandlers =
      <String, AcpRawNotificationHandler>{};
  final Map<JsonRpcId, Completer<Object?>> _pendingOutgoing =
      <JsonRpcId, Completer<Object?>>{};
  final Map<JsonRpcId, AcpCancelToken> _activeIncoming =
      <JsonRpcId, AcpCancelToken>{};

  final Completer<void> _doneCompleter = Completer<void>();
  StreamSubscription<Object?>? _subscription;
  int _nextId = 1;
  bool _isClosed = false;

  /// Whether this connection has closed.
  bool get isClosed => _isClosed;

  /// Completes when the connection closes or the transport terminates.
  Future<void> get done => _doneCompleter.future;

  /// Registers a handler for incoming JSON-RPC requests matching [method].
  void onRequest(String method, AcpRawRequestHandler handler) {
    _requestHandlers[method] = handler;
  }

  /// Registers a handler for incoming JSON-RPC notifications matching [method].
  void onNotification(String method, AcpRawNotificationHandler handler) {
    _notificationHandlers[method] = handler;
  }

  /// Removes a previously registered request handler.
  void removeRequestHandler(String method) {
    _requestHandlers.remove(method);
  }

  /// Removes a previously registered notification handler.
  void removeNotificationHandler(String method) {
    _notificationHandlers.remove(method);
  }

  /// Sends a JSON-RPC request and decodes the response payload with [decode].
  Future<T> sendRequest<T>(
    String method,
    Object? params,
    T Function(Object? result) decode, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) async {
    if (_isClosed) {
      throw const AcpTransportException(
        'Cannot send request on a closed AcpConnection',
      );
    }
    cancelToken?.throwIfCancelled();

    final id = JsonRpcId.integer(_nextId++);
    final completer = Completer<Object?>();
    _pendingOutgoing[id] = completer;

    Timer? timer;
    final effectiveTimeout = timeout ?? defaultTimeout;
    if (effectiveTimeout != null) {
      timer = Timer(effectiveTimeout, () {
        final pending = _pendingOutgoing.remove(id);
        if (pending != null && !pending.isCompleted) {
          unawaited(_sendCancelNotification(id));
          pending.completeError(AcpTimeoutException(method, effectiveTimeout));
        }
      });
    }

    void Function()? cancelListener;
    if (cancelToken != null) {
      cancelListener = () {
        final pending = _pendingOutgoing.remove(id);
        if (pending != null && !pending.isCompleted) {
          timer?.cancel();
          unawaited(_sendCancelNotification(id));
          pending.completeError(const AcpCancelledException());
        }
      };
      cancelToken.addListener(cancelListener);
    }

    try {
      await transport.send(
        JsonRpcRequest(id: id, method: method, params: params).toJson(),
      );
      final rawResult = await completer.future;
      return decode(rawResult);
    } catch (error) {
      _pendingOutgoing.remove(id);
      rethrow;
    } finally {
      timer?.cancel();
      if (cancelListener != null) {
        cancelToken?.removeListener(cancelListener);
      }
    }
  }

  /// Sends a one-way JSON-RPC notification.
  Future<void> sendNotification(String method, Object? params) async {
    if (_isClosed) {
      throw const AcpTransportException(
        'Cannot send notification on a closed AcpConnection',
      );
    }
    await transport.send(
      JsonRpcNotification(method: method, params: params).toJson(),
    );
  }

  Future<void> _sendCancelNotification(JsonRpcId requestId) async {
    if (_isClosed) return;
    try {
      await sendNotification(cancelRequestMethod, <String, Object?>{
        'requestId': requestId.toJson(),
      });
    } on Object {
      // Best-effort cancellation notification.
    }
  }

  void _onIncoming(Object? raw) {
    final JsonRpcMessage message;
    try {
      message = JsonRpcMessage.fromJson(raw);
    } on AcpFormatException catch (error, stackTrace) {
      onError?.call(error, stackTrace);
      // If we can extract an id, send Invalid Request; otherwise ignore cleanly.
      if (raw is Map && raw.containsKey('id')) {
        try {
          final id = JsonRpcId.fromJson(raw['id']);
          unawaited(
            _sendErrorResponse(
              id,
              AcpRpcException.invalidRequest(error.message),
            ),
          );
        } on Object {
          // Ignore unparseable id.
        }
      }
      return;
    }

    switch (message) {
      case JsonRpcRequest():
        unawaited(_handleIncomingRequest(message));
      case JsonRpcNotification():
        unawaited(_handleIncomingNotification(message));
      case JsonRpcResponse(:final id, :final result):
        final pending = _pendingOutgoing.remove(id);
        if (pending != null && !pending.isCompleted) {
          pending.complete(result);
        }
      case JsonRpcErrorResponse(:final id, :final error):
        final pending = _pendingOutgoing.remove(id);
        if (pending != null && !pending.isCompleted) {
          pending.completeError(error.toException());
        }
    }
  }

  Future<void> _handleIncomingRequest(JsonRpcRequest request) async {
    final cancelToken = AcpCancelToken();
    _activeIncoming[request.id] = cancelToken;
    final context = AcpRequestContext(
      id: request.id,
      method: request.method,
      cancelToken: cancelToken,
    );

    try {
      final handler = _requestHandlers[request.method];
      final Object? result;
      if (handler != null) {
        result = await handler(request.params, context);
      } else if (onUnknownRequest != null) {
        result = await onUnknownRequest!(
          request.method,
          request.params,
          context,
        );
      } else {
        throw AcpRpcException.methodNotFound(request.method);
      }

      if (!_isClosed) {
        await transport.send(
          JsonRpcResponse(id: request.id, result: result).toJson(),
        );
      }
    } on AcpRpcException catch (error) {
      await _sendErrorResponse(request.id, error);
    } on AcpFormatException catch (error) {
      await _sendErrorResponse(
        request.id,
        AcpRpcException.invalidParams(error.toString()),
      );
    } on AcpCancelledException catch (error) {
      await _sendErrorResponse(
        request.id,
        AcpRpcException.requestCancelled(error.message),
      );
    } on Object catch (error, stackTrace) {
      onError?.call(error, stackTrace);
      await _sendErrorResponse(
        request.id,
        AcpRpcException.internalError(error.toString()),
      );
    } finally {
      _activeIncoming.remove(request.id);
    }
  }

  Future<void> _handleIncomingNotification(
    JsonRpcNotification notification,
  ) async {
    if (notification.method == cancelRequestMethod) {
      _handleCancelNotification(notification.params);
      // Also allow custom listeners to observe $/cancel_request if registered.
    }

    final handler = _notificationHandlers[notification.method];
    try {
      if (handler != null) {
        await handler(notification.params);
      } else if (notification.method != cancelRequestMethod &&
          onUnknownNotification != null) {
        await onUnknownNotification!(notification.method, notification.params);
      }
    } on Object catch (error, stackTrace) {
      onError?.call(error, stackTrace);
    }
  }

  void _handleCancelNotification(Object? params) {
    if (params is! Map) return;
    try {
      final map = AcpJson.expectMap(params);
      if (!map.containsKey('requestId')) return;
      final requestId = JsonRpcId.fromJson(map['requestId']);
      _activeIncoming[requestId]?.cancel();
    } on Object {
      // Ignore malformed cancel notifications.
    }
  }

  Future<void> _sendErrorResponse(JsonRpcId id, AcpRpcException error) async {
    if (_isClosed) return;
    try {
      await transport.send(
        JsonRpcErrorResponse(
          id: id,
          error: JsonRpcError(
            code: error.code,
            message: error.message,
            data: error.data,
          ),
        ).toJson(),
      );
    } on Object catch (sendError, stackTrace) {
      onError?.call(sendError, stackTrace);
    }
  }

  void _onTransportDone() {
    _isClosed = true;
    for (final token in _activeIncoming.values) {
      token.cancel();
    }
    _activeIncoming.clear();

    final pending = List<Completer<Object?>>.of(_pendingOutgoing.values);
    _pendingOutgoing.clear();
    for (final completer in pending) {
      if (!completer.isCompleted) {
        completer.completeError(
          const AcpTransportException(
            'Transport closed before response arrived',
          ),
        );
      }
    }
    if (!_doneCompleter.isCompleted) {
      _doneCompleter.complete();
    }
  }

  /// Closes the connection and underlying transport.
  Future<void> close() async {
    if (_isClosed) return;
    _isClosed = true;
    await _subscription?.cancel();
    _subscription = null;
    await transport.close();
    _onTransportDone();
  }
}
