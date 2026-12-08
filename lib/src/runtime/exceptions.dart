/// Exceptions and standard JSON-RPC / ACP error codes.
library;

/// Base class for all exceptions thrown by `acp_sdk`.
sealed class AcpException implements Exception {
  const AcpException(this.message);

  /// Human-readable description of the error.
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// Thrown when an incoming JSON payload fails required schema validation.
///
/// The JSON-RPC connection layer automatically translates this exception into
/// a compliant JSON-RPC `-32602` (`Invalid params`) error response rather than
/// crashing the process with an unhandled [TypeError].
final class AcpFormatException extends AcpException {
  const AcpFormatException({
    required this.path,
    required String message,
    this.actualValue,
  }) : super(message);

  /// JSONPath-like location of the invalid value (e.g., `$.params.sessionId`).
  final String path;

  /// The offending value, when available.
  final Object? actualValue;

  @override
  String toString() => 'AcpFormatException at $path: $message';
}

/// Thrown when a remote peer returns a JSON-RPC error response or when a local
/// handler signals a protocol error.
final class AcpRpcException extends AcpException {
  const AcpRpcException({
    required this.code,
    required String message,
    this.data,
  }) : super(message);

  /// Standard JSON-RPC 2.0 and ACP error codes.
  static const int parseErrorCode = -32700;
  static const int invalidRequestCode = -32600;
  static const int methodNotFoundCode = -32601;
  static const int invalidParamsCode = -32602;
  static const int internalErrorCode = -32603;
  static const int requestCancelledCode = -32800;
  static const int authRequiredCode = -32000;
  static const int resourceNotFoundCode = -32002;

  factory AcpRpcException.parseError([
    String message = 'Parse error',
    Object? data,
  ]) => AcpRpcException(code: parseErrorCode, message: message, data: data);

  factory AcpRpcException.invalidRequest([
    String message = 'Invalid request',
    Object? data,
  ]) => AcpRpcException(code: invalidRequestCode, message: message, data: data);

  factory AcpRpcException.methodNotFound(String method) => AcpRpcException(
    code: methodNotFoundCode,
    message: 'Method not found: $method',
  );

  factory AcpRpcException.invalidParams([
    String message = 'Invalid params',
    Object? data,
  ]) => AcpRpcException(code: invalidParamsCode, message: message, data: data);

  factory AcpRpcException.internalError([
    String message = 'Internal error',
    Object? data,
  ]) => AcpRpcException(code: internalErrorCode, message: message, data: data);

  factory AcpRpcException.requestCancelled([
    String message = 'Request cancelled',
  ]) => AcpRpcException(code: requestCancelledCode, message: message);

  factory AcpRpcException.authRequired([
    String message = 'Authentication required',
    Object? data,
  ]) => AcpRpcException(code: authRequiredCode, message: message, data: data);

  factory AcpRpcException.resourceNotFound([
    String message = 'Resource not found',
    Object? data,
  ]) =>
      AcpRpcException(code: resourceNotFoundCode, message: message, data: data);

  /// JSON-RPC integer error code.
  final int code;

  /// Optional structured error data.
  final Object? data;

  Map<String, Object?> toJson() => <String, Object?>{
    'code': code,
    'message': message,
    if (data != null) 'data': data,
  };

  @override
  String toString() =>
      'AcpRpcException($code): $message${data != null ? ' (data: $data)' : ''}';
}

/// Thrown when the underlying transport closes unexpectedly or fails to write.
final class AcpTransportException extends AcpException {
  const AcpTransportException(super.message, {this.cause});

  /// Underlying error, if any.
  final Object? cause;

  @override
  String toString() =>
      'AcpTransportException: $message${cause != null ? ' ($cause)' : ''}';
}

/// Thrown when an outgoing JSON-RPC request exceeds its configured timeout.
final class AcpTimeoutException extends AcpException {
  const AcpTimeoutException(this.method, this.timeout)
    : super('Request "$method" timed out after $timeout');

  final String method;
  final Duration timeout;
}

/// Thrown when an operation is cancelled via an [AcpCancelToken].
final class AcpCancelledException extends AcpException {
  const AcpCancelledException([super.message = 'Operation cancelled']);
}
