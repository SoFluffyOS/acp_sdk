/// Platform-agnostic transport abstractions for ACP JSON-RPC 2.0 communication.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'exceptions.dart';

/// Callback invoked when [NdjsonTransport] encounters a non-JSON line or an
/// oversized line exceeding `maxLineBytes` on its input byte stream (e.g.,
/// stray CLI startup banners or log messages written to `stdout` by an agent).
typedef ProtocolNoiseHandler = void Function(String line, Object error);

/// Bidirectional message transport carrying decoded JSON-RPC frames.
abstract interface class AcpTransport {
  /// Stream of decoded JSON messages received from the remote peer.
  Stream<Object?> get incoming;

  /// Sends a JSON-RPC message object to the remote peer.
  Future<void> send(Map<String, Object?> message);

  /// Closes the transport and releases underlying resources.
  Future<void> close();

  /// Whether [close] has been called or the transport has terminated.
  bool get isClosed;
}

/// Newline-delimited JSON (NDJSON) transport over arbitrary byte streams
/// (`stdin`/`stdout`, sockets, pipes, etc.).
///
/// Designed for real-world ACP subprocess robustness and bounded memory:
/// - Single-pass byte-level `\n` (`0x0A`) framing directly on chunks (handles
///   arbitrary chunk boundaries and split multi-byte UTF-8 sequences cleanly).
/// - Bounded line buffer via [maxLineBytes] (default 16 MiB) prevents OOM if
///   a misbehaving subprocess emits unbounded non-newline garbage on stdout;
///   recovers cleanly on the next newline.
/// - Skips blank/whitespace lines.
/// - Tolerates stray non-JSON lines on stdout by reporting them to
///   [onProtocolNoise] instead of terminating the connection stream.
/// - Serializes outgoing writes so concurrent calls to [send] never interleave.
final class NdjsonTransport implements AcpTransport {
  NdjsonTransport({
    required Stream<List<int>> input,
    required StreamSink<List<int>> output,
    this.onProtocolNoise,
    this.closeOutputOnClose = true,
    this.maxLineBytes = defaultMaxLineBytes,
  }) : _output = output {
    _controller = StreamController<Object?>(
      onCancel: () {
        unawaited(_subscription?.cancel());
      },
    );

    _subscription = input.listen(
      _onChunk,
      onError: (Object error, StackTrace stackTrace) {
        if (!_controller.isClosed) {
          _controller.addError(
            AcpTransportException('Transport read error', cause: error),
            stackTrace,
          );
        }
      },
      onDone: _onInputDone,
    );
  }

  /// Default maximum single-line frame size (16 MiB).
  static const int defaultMaxLineBytes = 16 * 1024 * 1024;

  static const int _lf = 0x0A;
  static const int _cr = 0x0D;

  final StreamSink<List<int>> _output;

  /// Optional observer for non-JSON or oversized lines received on the stream.
  final ProtocolNoiseHandler? onProtocolNoise;

  /// Whether [close] should close the underlying output sink.
  final bool closeOutputOnClose;

  /// Maximum bytes buffered for a single NDJSON line, or `null` for unlimited.
  ///
  /// If a line exceeds this limit, its bytes are discarded until the next `\n`,
  /// [onProtocolNoise] is invoked, and subsequent lines continue normally.
  final int? maxLineBytes;

  late final StreamController<Object?> _controller;
  StreamSubscription<List<int>>? _subscription;
  final BytesBuilder _lineBuffer = BytesBuilder(copy: false);
  bool _discardingOversizedLine = false;
  Future<void> _writeQueue = Future<void>.value();
  bool _isClosed = false;

  @override
  Stream<Object?> get incoming => _controller.stream;

  @override
  bool get isClosed => _isClosed;

  void _onChunk(List<int> chunk) {
    if (chunk.isEmpty || _controller.isClosed) return;
    final bytes = chunk is Uint8List ? chunk : Uint8List.fromList(chunk);
    var start = 0;

    for (var i = 0; i < bytes.length; i++) {
      if (bytes[i] != _lf) continue;

      if (_discardingOversizedLine) {
        _discardingOversizedLine = false;
        _lineBuffer.clear();
        start = i + 1;
        continue;
      }

      final sliceEnd = (i > start && bytes[i - 1] == _cr) ? i - 1 : i;
      if (_lineBuffer.isEmpty) {
        if (sliceEnd > start) {
          final slice = Uint8List.sublistView(bytes, start, sliceEnd);
          final limit = maxLineBytes;
          if (limit != null && slice.length > limit) {
            _reportOversized(slice.length);
          } else {
            _decodeAndEmit(slice);
          }
        }
      } else {
        final sliceLen = sliceEnd - start;
        final limit = maxLineBytes;
        if (limit != null && _lineBuffer.length + sliceLen > limit) {
          final total = _lineBuffer.length + sliceLen;
          _lineBuffer.clear();
          _reportOversized(total);
        } else {
          if (sliceLen > 0) {
            _lineBuffer.add(Uint8List.sublistView(bytes, start, sliceEnd));
          }
          var lineBytes = _lineBuffer.takeBytes();
          if (lineBytes.isNotEmpty && lineBytes.last == _cr) {
            lineBytes = Uint8List.sublistView(
              lineBytes,
              0,
              lineBytes.length - 1,
            );
          }
          _decodeAndEmit(lineBytes);
        }
      }

      start = i + 1;
    }

    // Buffer trailing partial line bytes (respecting maxLineBytes).
    if (start < bytes.length && !_discardingOversizedLine) {
      final remaining = bytes.length - start;
      final limit = maxLineBytes;
      if (limit != null && _lineBuffer.length + remaining > limit) {
        final total = _lineBuffer.length + remaining;
        _lineBuffer.clear();
        _discardingOversizedLine = true;
        _reportOversized(total);
      } else {
        // Copy only the remaining slice so the incoming chunk can be GC'd.
        _lineBuffer.add(bytes.sublist(start));
      }
    }
  }

  void _onInputDone() {
    if (!_discardingOversizedLine && _lineBuffer.isNotEmpty) {
      var trailing = _lineBuffer.takeBytes();
      if (trailing.isNotEmpty && trailing.last == _cr) {
        trailing = Uint8List.sublistView(trailing, 0, trailing.length - 1);
      }
      _decodeAndEmit(trailing);
    } else {
      _lineBuffer.clear();
    }
    _isClosed = true;
    if (!_controller.isClosed) {
      unawaited(_controller.close());
    }
  }

  void _reportOversized(int observedBytes) {
    onProtocolNoise?.call(
      '<oversized line: $observedBytes bytes>',
      AcpTransportException(
        'NDJSON line exceeded maxLineBytes ($maxLineBytes bytes)',
      ),
    );
  }

  void _decodeAndEmit(Uint8List lineBytes) {
    if (lineBytes.isEmpty) return;
    final rawLine = utf8.decode(lineBytes, allowMalformed: true);
    final trimmed = rawLine.trim();
    if (trimmed.isEmpty) return;

    try {
      final decoded = jsonDecode(trimmed);
      if (!_controller.isClosed) {
        _controller.add(decoded);
      }
    } on Object catch (error) {
      // Real-world CLI agents sometimes leak banners or debug logs to stdout.
      // Report noise without tearing down the active ACP session.
      onProtocolNoise?.call(rawLine, error);
    }
  }

  @override
  Future<void> send(Map<String, Object?> message) {
    if (_isClosed) {
      return Future<void>.error(
        const AcpTransportException('Cannot send on a closed NdjsonTransport'),
      );
    }
    final encoded = utf8.encode('${jsonEncode(message)}\n');
    final next = _writeQueue.then((_) async {
      if (_isClosed) {
        throw const AcpTransportException(
          'Cannot send on a closed NdjsonTransport',
        );
      }
      try {
        _output.add(encoded);
      } on Object catch (error) {
        throw AcpTransportException(
          'Failed to write NDJSON frame',
          cause: error,
        );
      }
    });
    _writeQueue = next.catchError((Object _) {});
    return next;
  }

  @override
  Future<void> close() async {
    if (_isClosed) return;
    _isClosed = true;
    _lineBuffer.clear();
    await _subscription?.cancel();
    _subscription = null;
    if (closeOutputOnClose) {
      try {
        await _output.close();
      } on Object {
        // Ignore close errors on already-broken pipes.
      }
    }
    if (!_controller.isClosed) {
      await _controller.close();
    }
  }
}

/// In-memory duplex transport pair for fast, deterministic tests and
/// in-process client/agent hosting.
final class MemoryTransport implements AcpTransport {
  MemoryTransport._(this._incoming, this._outgoing);

  /// Creates two connected endpoints `(clientTransport, agentTransport)`.
  ///
  /// Messages sent on endpoint A are JSON-round-tripped (when [cloneViaJson]
  /// is `true`, the default) and delivered on endpoint B's [incoming] stream,
  /// ensuring tests exercise real wire serialization behavior.
  static (MemoryTransport, MemoryTransport) createPair({
    bool cloneViaJson = true,
  }) {
    // ignore: close_sinks
    final aToB = StreamController<Object?>();
    // ignore: close_sinks
    final bToA = StreamController<Object?>();
    final a = MemoryTransport._(bToA, aToB).._cloneViaJson = cloneViaJson;
    final b = MemoryTransport._(aToB, bToA).._cloneViaJson = cloneViaJson;
    return (a, b);
  }

  final StreamController<Object?> _incoming;
  final StreamController<Object?> _outgoing;
  bool _cloneViaJson = true;
  bool _isClosed = false;

  @override
  Stream<Object?> get incoming => _incoming.stream;

  @override
  bool get isClosed => _isClosed;

  @override
  Future<void> send(Map<String, Object?> message) async {
    if (_isClosed || _outgoing.isClosed) {
      throw const AcpTransportException('MemoryTransport is closed');
    }
    final payload = _cloneViaJson ? jsonDecode(jsonEncode(message)) : message;
    _outgoing.add(payload);
  }

  @override
  Future<void> close() async {
    if (_isClosed) return;
    _isClosed = true;
    if (!_outgoing.isClosed) {
      await _outgoing.close();
    }
    if (!_incoming.isClosed) {
      await _incoming.close();
    }
  }
}
