/// JSON-RPC 2.0 wire-format message types and safe frame decoding.
library;

import 'exceptions.dart';
import 'json_utils.dart';

/// A JSON-RPC 2.0 request/response identifier (`int`, `String`, or `null`).
final class JsonRpcId {
  const JsonRpcId.integer(int this.value);
  const JsonRpcId.string(String this.value);
  const JsonRpcId.nullId() : value = null;

  factory JsonRpcId.fromJson(Object? json, [String path = r'$.id']) {
    if (json == null) return const JsonRpcId.nullId();
    if (json is String) return JsonRpcId.string(json);
    if (json is int) return JsonRpcId.integer(json);
    if (json is double && json.isFinite && json == json.truncateToDouble()) {
      return JsonRpcId.integer(json.toInt());
    }
    throw AcpFormatException(
      path: path,
      message:
          'JSON-RPC id must be String, int, or null; got ${json.runtimeType}',
      actualValue: json,
    );
  }

  /// Underlying JSON primitive (`int`, `String`, or `null`).
  final Object? value;

  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is JsonRpcId && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'JsonRpcId($value)';
}

/// Wire-level JSON-RPC 2.0 error payload.
final class JsonRpcError {
  const JsonRpcError({required this.code, required this.message, this.data});

  factory JsonRpcError.fromJson(Object? json, [String path = r'$.error']) {
    final map = AcpJson.expectMap(json, path);
    final code = AcpJson.readRequired<int>(
      map,
      'code',
      AcpJson.expectInt,
      parentPath: path,
    );
    final message = AcpJson.readWithDefault<String>(
      map,
      'message',
      AcpJson.expectString,
      () => 'Unknown JSON-RPC error',
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    );
    return JsonRpcError(code: code, message: message, data: map['data']);
  }

  final int code;
  final String message;
  final Object? data;

  AcpRpcException toException() =>
      AcpRpcException(code: code, message: message, data: data);

  Map<String, Object?> toJson() => <String, Object?>{
    'code': code,
    'message': message,
    if (data != null) 'data': data,
  };
}

/// Decoded JSON-RPC 2.0 wire frame.
sealed class JsonRpcMessage {
  const JsonRpcMessage();

  Map<String, Object?> toJson();

  /// Safely decodes a raw JSON object into a [JsonRpcMessage].
  ///
  /// Throws [AcpFormatException] if the payload is not a valid JSON-RPC frame.
  static JsonRpcMessage fromJson(Object? raw) {
    final map = AcpJson.expectMap(raw, r'$');
    final hasMethod = map.containsKey('method');
    final hasId = map.containsKey('id');

    if (hasMethod) {
      final method = AcpJson.readRequired<String>(
        map,
        'method',
        AcpJson.expectString,
      );
      final params = map['params'];
      if (hasId) {
        final id = JsonRpcId.fromJson(map['id']);
        return JsonRpcRequest(id: id, method: method, params: params);
      }
      return JsonRpcNotification(method: method, params: params);
    }

    if (hasId) {
      final id = JsonRpcId.fromJson(map['id']);
      if (map.containsKey('error') && map['error'] != null) {
        return JsonRpcErrorResponse(
          id: id,
          error: JsonRpcError.fromJson(map['error']),
        );
      }
      if (map.containsKey('result')) {
        return JsonRpcResponse(id: id, result: map['result']);
      }
    }

    throw const AcpFormatException(
      path: r'$',
      message: 'Unrecognized JSON-RPC 2.0 message structure',
    );
  }
}

/// Incoming or outgoing JSON-RPC 2.0 request expecting a response.
final class JsonRpcRequest extends JsonRpcMessage {
  const JsonRpcRequest({required this.id, required this.method, this.params});

  final JsonRpcId id;
  final String method;
  final Object? params;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    'jsonrpc': '2.0',
    'id': id.toJson(),
    'method': method,
    if (params != null) 'params': params,
  };
}

/// Incoming or outgoing JSON-RPC 2.0 one-way notification.
final class JsonRpcNotification extends JsonRpcMessage {
  const JsonRpcNotification({required this.method, this.params});

  final String method;
  final Object? params;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    'jsonrpc': '2.0',
    'method': method,
    if (params != null) 'params': params,
  };
}

/// Successful JSON-RPC 2.0 response.
final class JsonRpcResponse extends JsonRpcMessage {
  const JsonRpcResponse({required this.id, this.result});

  final JsonRpcId id;
  final Object? result;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    'jsonrpc': '2.0',
    'id': id.toJson(),
    'result': result,
  };
}

/// Error JSON-RPC 2.0 response.
final class JsonRpcErrorResponse extends JsonRpcMessage {
  const JsonRpcErrorResponse({required this.id, required this.error});

  final JsonRpcId id;
  final JsonRpcError error;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    'jsonrpc': '2.0',
    'id': id.toJson(),
    'error': error.toJson(),
  };
}
