// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source: agentclientprotocol/agent-client-protocol @ schema-v2.0.0-beta.9 (stable)
// ignore_for_file: lines_longer_than_80_chars, unused_element,
// ignore_for_file: unnecessary_cast, avoid_catching_errors,
// ignore_for_file: prefer_const_constructors, non_constant_identifier_names,
// ignore_for_file: unnecessary_lambdas, use_null_aware_elements

library;

import '../../runtime/exceptions.dart';
import '../../runtime/json_utils.dart';

/// An absolute filesystem path used by the protocol.
///
/// Uses the native syntax of the machine the Agent runs on, such as `/home/user/project`,
/// `C:\Users\user\project`, or `\\server\share\project`. It is not a URI.
typedef AbsolutePath = String;

/// Authentication-related extension capabilities supported by the Agent.
///
/// This object does not advertise support for `auth/login` or `auth/logout`.
/// Those methods are advertised by a non-empty `authMethods` list in the
/// `initialize` response.
final class AgentAuthCapabilities {
  const AgentAuthCapabilities({
    this.status,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AgentAuthCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AgentAuthCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AgentAuthCapabilities(
    status: AcpJson.readOptional<AuthStatusCapabilities>(
      map,
      'status',
      AuthStatusCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'status', '_meta'};

  /// Whether the Agent supports the `auth/status` method.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports the `auth/status` method and can send
  /// `auth/status_update` notifications.
  final AuthStatusCapabilities? status;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (status != null) 'status': status!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  AgentAuthCapabilities copyWith({
    Object? status = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AgentAuthCapabilities(
    status: identical(status, acpUnset)
        ? this.status
        : status as AuthStatusCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentAuthCapabilities &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(status),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'AgentAuthCapabilities(status: $status, meta: $meta)';
}

/// Capabilities supported by the Agent.
///
/// Advertised during initialization to inform the Client about
/// available features and content types.
///
/// See protocol docs: [Agent Capabilities](https://agentclientprotocol.com/protocol/v2/initialization#agent-capabilities)
final class AgentCapabilities {
  const AgentCapabilities({
    this.session,
    this.auth,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AgentCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AgentCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AgentCapabilities(
    session: AcpJson.readOptional<SessionCapabilities>(
      map,
      'session',
      SessionCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    auth: AcpJson.readOptional<AgentAuthCapabilities>(
      map,
      'auth',
      AgentAuthCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'session', 'auth', '_meta'};

  /// Session capabilities supported by the Agent.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not support the
  /// `session/*` methods. Supplying `{}` means the Agent supports the
  /// baseline session methods: `session/new`, `session/list`,
  /// `session/resume`, `session/close`, `session/prompt`, `session/cancel`,
  /// and `session/update`.
  final SessionCapabilities? session;

  /// Authentication-related extension capabilities supported by the Agent.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise any
  /// authentication-related extensions. This field does not advertise support
  /// for `auth/login` or `auth/logout`. Those methods are advertised by a
  /// non-empty `authMethods` list in the `initialize` response.
  final AgentAuthCapabilities? auth;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (session != null) 'session': session!.toJson(),
    if (auth != null) 'auth': auth!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  AgentCapabilities copyWith({
    Object? session = acpUnset,
    Object? auth = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AgentCapabilities(
    session: identical(session, acpUnset)
        ? this.session
        : session as SessionCapabilities?,
    auth: identical(auth, acpUnset)
        ? this.auth
        : auth as AgentAuthCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentCapabilities &&
          AcpJson.deepEquals(other.session, session) &&
          AcpJson.deepEquals(other.auth, auth) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(session),
    AcpJson.deepHash(auth),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AgentCapabilities(session: $session, auth: $auth, meta: $meta)';
}

/// An Agent message upsert.
///
/// Only `messageId` is required. `content` has patch semantics:
/// an omitted field leaves existing message content unchanged, `null` clears the
/// value, and a concrete array replaces the previous value. For a new
/// `messageId`, omitted `content` starts empty. `content` is replaced as a
/// whole array. Send `[]` or `null` to clear it.
///
/// Message updates and chunks are applied in the order they are received. When
/// an `agent_message` update includes `content`, that array replaces any
/// content previously accumulated for the message, including content from
/// earlier chunks. Later chunks with the same `messageId` append to the current
/// content.
final class AgentMessage {
  const AgentMessage({
    required this.messageId,
    this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AgentMessage.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AgentMessage _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AgentMessage(
    messageId: AcpJson.readRequired<MessageId>(
      map,
      'messageId',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readOptional<List<ContentBlock>>(
      map,
      'content',
      (v, p) => AcpJson.expectList<ContentBlock>(
        v,
        ContentBlock.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'messageId',
    'content',
    '_meta',
  };

  /// A unique identifier for the message.
  final MessageId messageId;

  /// Complete replacement content for this message.
  final List<ContentBlock>? content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'messageId': messageId,
    if (content != null)
      'content': content!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  AgentMessage copyWith({
    MessageId? messageId,
    Object? content = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AgentMessage(
    messageId: messageId ?? this.messageId,
    content: identical(content, acpUnset)
        ? this.content
        : content as List<ContentBlock>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentMessage &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AgentMessage(messageId: $messageId, content: $content, meta: $meta)';
}

/// A JSON-RPC notification object.
final class AgentNotification {
  const AgentNotification({
    required this.method,
    this.params,
    this.extra = const <String, Object?>{},
  });

  factory AgentNotification.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AgentNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AgentNotification(
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: map['params'],
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'method', 'params'};

  /// The notification method name.
  final String method;

  /// Method-specific notification parameters.
  final Object? params;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'method': method,
    if (params != null) 'params': params!,
  };

  AgentNotification copyWith({
    String? method,
    Object? params = acpUnset,
    Map<String, Object?>? extra,
  }) => AgentNotification(
    method: method ?? this.method,
    params: identical(params, acpUnset) ? this.params : params as Object?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentNotification &&
          AcpJson.deepEquals(other.method, method) &&
          AcpJson.deepEquals(other.params, params) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(method),
    AcpJson.deepHash(params),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'AgentNotification(method: $method, params: $params)';
}

/// A JSON-RPC request object.
final class AgentRequest {
  const AgentRequest({
    required this.id,
    required this.method,
    this.params,
    this.extra = const <String, Object?>{},
  });

  factory AgentRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AgentRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AgentRequest(
    id: AcpJson.readRequired<RequestId>(
      map,
      'id',
      RequestId.fromJson,
      parentPath: path,
    ),
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: map['params'],
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'id', 'method', 'params'};

  /// The request id used to correlate the matching response.
  final RequestId id;

  /// The method name to invoke.
  final String method;

  /// Method-specific request parameters.
  final Object? params;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id.toJson(),
    'method': method,
    if (params != null) 'params': params!,
  };

  AgentRequest copyWith({
    RequestId? id,
    String? method,
    Object? params = acpUnset,
    Map<String, Object?>? extra,
  }) => AgentRequest(
    id: id ?? this.id,
    method: method ?? this.method,
    params: identical(params, acpUnset) ? this.params : params as Object?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentRequest &&
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.method, method) &&
          AcpJson.deepEquals(other.params, params) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(method),
    AcpJson.deepHash(params),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AgentRequest(id: $id, method: $method, params: $params)';
}

/// A JSON-RPC response object.
sealed class AgentResponse {
  const AgentResponse();

  Map<String, Object?> toJson();

  factory AgentResponse.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    if (map.containsKey('id') && map.containsKey('result')) {
      try {
        return AgentResponseResult.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    if (map.containsKey('id') && map.containsKey('error')) {
      try {
        return AgentResponseError.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    return AgentResponseUnknown.fromJson(map, path);
  }
}

/// A successful JSON-RPC response.
final class AgentResponseResult extends AgentResponse {
  const AgentResponseResult({
    required this.id,
    this.result,
    this.extra = const <String, Object?>{},
  });

  factory AgentResponseResult.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return AgentResponseResult(
      id: AcpJson.readRequired<RequestId>(
        map,
        'id',
        RequestId.fromJson,
        parentPath: path,
      ),
      result: AcpJson.readRequired<Object?>(
        map,
        'result',
        (v, _) => v,
        parentPath: path,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{'id', 'result'};

  /// The id of the request this response answers.
  final RequestId id;

  /// Method-specific response data.
  final Object? result;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id.toJson(),
    if (result != null) 'result': result!,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentResponseResult &&
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.result, result) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(result),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'AgentResponseResult(id: $id, result: $result)';
}

/// A failed JSON-RPC response.
final class AgentResponseError extends AgentResponse {
  const AgentResponseError({
    this.id,
    required this.error,
    this.extra = const <String, Object?>{},
  });

  factory AgentResponseError.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return AgentResponseError(
      id: AcpJson.readRequired<Object?>(
        map,
        'id',
        (v, _) => v,
        parentPath: path,
      ),
      error: AcpJson.readRequired<Error>(
        map,
        'error',
        Error.fromJson,
        parentPath: path,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{'id', 'error'};

  /// The id of the request this response answers.
  ///
  /// Required. `null` only when the request's id could not be determined, such as
  /// for a parse error or an invalid request.
  final Object? id;

  /// Method-specific error data.
  final Error error;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (id != null) 'id': id!,
    'error': error.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentResponseError &&
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.error, error) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(error),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'AgentResponseError(id: $id, error: $error)';
}

/// Forward-compatible fallback for unrecognized [AgentResponse] values.
final class AgentResponseUnknown extends AgentResponse {
  const AgentResponseUnknown({required this.rawJson});

  factory AgentResponseUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return AgentResponseUnknown(
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentResponseUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'AgentResponseUnknown($rawJson)';
}

/// An Agent thought or reasoning message upsert.
///
/// Only `messageId` is required. `content` has patch semantics:
/// an omitted field leaves existing thought content unchanged, `null` clears the
/// value, and a concrete array replaces the previous value. For a new
/// `messageId`, omitted `content` starts empty. `content` is replaced as a
/// whole array. Send `[]` or `null` to clear it.
///
/// Message updates and chunks are applied in the order they are received. When
/// an `agent_thought` update includes `content`, that array replaces any
/// content previously accumulated for the thought, including content from
/// earlier chunks. Later chunks with the same `messageId` append to the current
/// content.
final class AgentThought {
  const AgentThought({
    required this.messageId,
    this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AgentThought.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AgentThought _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AgentThought(
    messageId: AcpJson.readRequired<MessageId>(
      map,
      'messageId',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readOptional<List<ContentBlock>>(
      map,
      'content',
      (v, p) => AcpJson.expectList<ContentBlock>(
        v,
        ContentBlock.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'messageId',
    'content',
    '_meta',
  };

  /// A unique identifier for the thought message.
  final MessageId messageId;

  /// Complete replacement content for this thought message.
  final List<ContentBlock>? content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'messageId': messageId,
    if (content != null)
      'content': content!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  AgentThought copyWith({
    MessageId? messageId,
    Object? content = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AgentThought(
    messageId: messageId ?? this.messageId,
    content: identical(content, acpUnset)
        ? this.content
        : content as List<ContentBlock>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentThought &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AgentThought(messageId: $messageId, content: $content, meta: $meta)';
}

/// Optional annotations for the Client. The Client can use annotations to inform how objects are used or displayed
final class Annotations {
  const Annotations({
    this.audience,
    this.lastModified,
    this.priority,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Annotations.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Annotations _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Annotations(
    audience: AcpJson.readOptional<List<Role>>(
      map,
      'audience',
      (v, p) => AcpJson.expectList<Role>(
        v,
        Role.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    lastModified: AcpJson.readOptional<String>(
      map,
      'lastModified',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    priority: AcpJson.readOptional<double>(
      map,
      'priority',
      AcpJson.expectDouble,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'audience',
    'lastModified',
    'priority',
    '_meta',
  };

  /// Intended recipients for this content, such as the user or assistant.
  ///
  /// Omitted and `null` are equivalent and mean no audience is specified.
  final List<Role>? audience;

  /// Timestamp indicating when the underlying resource was last modified.
  ///
  /// Should be an ISO 8601 formatted string (e.g., "2025-01-12T15:00:58Z"), as in MCP.
  ///
  /// Omitted and `null` are equivalent and mean the modification time is not reported.
  final String? lastModified;

  /// Relative importance of this content when Clients choose what to surface, from 0 (least
  /// important) to 1 (most important).
  ///
  /// Omitted and `null` are equivalent and mean no priority is specified.
  final double? priority;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (audience != null)
      'audience': audience!.map<Object?>((item) => item.toJson()).toList(),
    if (lastModified != null) 'lastModified': lastModified!,
    if (priority != null) 'priority': priority!,
    if (meta != null) '_meta': meta!,
  };

  Annotations copyWith({
    Object? audience = acpUnset,
    Object? lastModified = acpUnset,
    Object? priority = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Annotations(
    audience: identical(audience, acpUnset)
        ? this.audience
        : audience as List<Role>?,
    lastModified: identical(lastModified, acpUnset)
        ? this.lastModified
        : lastModified as String?,
    priority: identical(priority, acpUnset)
        ? this.priority
        : priority as double?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Annotations &&
          AcpJson.deepEquals(other.audience, audience) &&
          AcpJson.deepEquals(other.lastModified, lastModified) &&
          AcpJson.deepEquals(other.priority, priority) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(audience),
    AcpJson.deepHash(lastModified),
    AcpJson.deepHash(priority),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'Annotations(audience: $audience, lastModified: $lastModified, priority: $priority, meta: $meta)';
}

/// Audio provided to or from an LLM.
final class AudioContent {
  const AudioContent({
    required this.data,
    required this.mimeType,
    this.annotations,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AudioContent.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AudioContent _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AudioContent(
    data: AcpJson.readRequired<String>(
      map,
      'data',
      AcpJson.expectString,
      parentPath: path,
    ),
    mimeType: AcpJson.readRequired<MediaType>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
    ),
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'data',
    'mimeType',
    'annotations',
    '_meta',
  };

  /// Base64-encoded media payload.
  final String data;

  /// MIME type describing the encoded media payload.
  final MediaType mimeType;

  /// Optional annotations that help Clients decide how to display or route this content.
  ///
  /// Omitted and `null` are equivalent and mean no annotations are provided.
  final Annotations? annotations;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'data': data,
    'mimeType': mimeType,
    if (annotations != null) 'annotations': annotations!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  AudioContent copyWith({
    String? data,
    MediaType? mimeType,
    Object? annotations = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AudioContent(
    data: data ?? this.data,
    mimeType: mimeType ?? this.mimeType,
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioContent &&
          AcpJson.deepEquals(other.data, data) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(data),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AudioContent(data: $data, mimeType: $mimeType, annotations: $annotations, meta: $meta)';
}

/// An account or credential the Agent has configured, such as a signed-in user
/// account or an API key.
///
/// All fields are for display only. Agents MUST NOT put secrets in any field.
/// Clients MUST NOT use the fields as stable account identifiers.
/// Clients SHOULD NOT log `name`, `email`, or `organization`, or send them
/// elsewhere, such as to telemetry.
///
/// See protocol docs: [Accounts](https://agentclientprotocol.com/protocol/v2/authentication#accounts)
final class AuthAccount {
  const AuthAccount({
    required this.label,
    this.description,
    this.active,
    this.name,
    this.email,
    this.organization,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthAccount.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthAccount _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthAccount(
    label: AcpJson.readRequired<String>(
      map,
      'label',
      AcpJson.expectString,
      parentPath: path,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    active: AcpJson.readOptional<bool>(
      map,
      'active',
      AcpJson.expectBool,
      parentPath: path,
      defaultOnError: true,
    ),
    name: AcpJson.readOptional<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    email: AcpJson.readOptional<String>(
      map,
      'email',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    organization: AcpJson.readOptional<String>(
      map,
      'organization',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'label',
    'description',
    'active',
    'name',
    'email',
    'organization',
    '_meta',
  };

  /// Human-readable name for the account, in plain text, for example `Claude Max`,
  /// `OpenAI API key`, or `Vertex AI`. Clients can show it on its own.
  final String label;

  /// Short description shown with the label, in plain text, such as the credential
  /// source `API key helper`. Agents MUST NOT put credentials in this field.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is reported.
  final String? description;

  /// Whether the Agent currently uses this account by default.
  ///
  /// Several accounts can be active, for example one per provider.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not say whether it uses this account.
  final bool? active;

  /// Display name of the user, such as a username or full name.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no name is reported.
  final String? name;

  /// Email address of the user.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no email is reported.
  final String? email;

  /// Display name of the organization, team, or workspace the account is using.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no organization is reported.
  final String? organization;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'label': label,
    if (description != null) 'description': description!,
    if (active != null) 'active': active!,
    if (name != null) 'name': name!,
    if (email != null) 'email': email!,
    if (organization != null) 'organization': organization!,
    if (meta != null) '_meta': meta!,
  };

  AuthAccount copyWith({
    String? label,
    Object? description = acpUnset,
    Object? active = acpUnset,
    Object? name = acpUnset,
    Object? email = acpUnset,
    Object? organization = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthAccount(
    label: label ?? this.label,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    active: identical(active, acpUnset) ? this.active : active as bool?,
    name: identical(name, acpUnset) ? this.name : name as String?,
    email: identical(email, acpUnset) ? this.email : email as String?,
    organization: identical(organization, acpUnset)
        ? this.organization
        : organization as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthAccount &&
          AcpJson.deepEquals(other.label, label) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.active, active) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.email, email) &&
          AcpJson.deepEquals(other.organization, organization) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(label),
    AcpJson.deepHash(description),
    AcpJson.deepHash(active),
    AcpJson.deepHash(name),
    AcpJson.deepHash(email),
    AcpJson.deepHash(organization),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AuthAccount(label: $label, description: $description, active: $active, name: $name, email: $email, organization: $organization, meta: $meta)';
}

/// Describes an available authentication method.
///
/// The `type` field acts as the discriminator in the serialized JSON form.
sealed class AuthMethod {
  const AuthMethod();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory AuthMethod.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'terminal':
        return AuthMethodTerminalVariant.fromJson(map, path);
      case 'agent':
        return AuthMethodAgentVariant.fromJson(map, path);
      default:
        return AuthMethodUnknown.fromJson(map, path);
    }
  }
}

/// Client runs the configured Agent program as a separate interactive
/// process, without passing this method to `auth/login`.
final class AuthMethodTerminalVariant extends AuthMethod {
  const AuthMethodTerminalVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory AuthMethodTerminalVariant.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return AuthMethodTerminalVariant(
      AuthMethodTerminal._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final AuthMethodTerminal value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'terminal';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'terminal',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthMethodTerminalVariant &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'AuthMethodTerminalVariant(value: $value, extra: $extra)';
}

/// Agent handles authentication itself through `auth/login`.
///
/// The `type` discriminator value is `agent`.
final class AuthMethodAgentVariant extends AuthMethod {
  const AuthMethodAgentVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory AuthMethodAgentVariant.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return AuthMethodAgentVariant(
      AuthMethodAgent._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final AuthMethodAgent value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'agent';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'agent',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthMethodAgentVariant &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'AuthMethodAgentVariant(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [AuthMethod] variants.
final class AuthMethodUnknown extends AuthMethod {
  const AuthMethodUnknown({this.discriminator, required this.rawJson});

  factory AuthMethodUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return AuthMethodUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthMethodUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'AuthMethodUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Agent handles authentication itself through `auth/login`.
///
/// The `type` discriminator value is `agent`.
final class AuthMethodAgent {
  const AuthMethodAgent({
    required this.methodId,
    required this.name,
    this.description,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthMethodAgent.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthMethodAgent _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthMethodAgent(
    methodId: AcpJson.readRequired<AuthMethodId>(
      map,
      'methodId',
      AcpJson.expectString,
      parentPath: path,
    ),
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'methodId',
    'name',
    'description',
    '_meta',
  };

  /// Unique identifier for this authentication method.
  final AuthMethodId methodId;

  /// Human-readable name of the authentication method, shown to users as plain text.
  final String name;

  /// Optional human-readable description of this authentication method.
  /// May contain Markdown.
  ///
  /// Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'methodId': methodId,
    'name': name,
    if (description != null) 'description': description!,
    if (meta != null) '_meta': meta!,
  };

  AuthMethodAgent copyWith({
    AuthMethodId? methodId,
    String? name,
    Object? description = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthMethodAgent(
    methodId: methodId ?? this.methodId,
    name: name ?? this.name,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthMethodAgent &&
          AcpJson.deepEquals(other.methodId, methodId) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(methodId),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AuthMethodAgent(methodId: $methodId, name: $name, description: $description, meta: $meta)';
}

/// Typed identifier used for auth method values on the wire.
typedef AuthMethodId = String;

/// Terminal-based authentication method.
///
/// The Client runs the configured Agent program as a separate interactive
/// process for the user to authenticate via a TUI. Agents MUST advertise this
/// method only when the Client enabled its terminal authentication capability.
/// A zero exit status signals success. Any other termination signals failure.
/// The Client MUST NOT pass this method to `auth/login`.
final class AuthMethodTerminal {
  const AuthMethodTerminal({
    required this.methodId,
    required this.name,
    this.description,
    this.args = const <String>[],
    this.env = const <EnvVariable>[],
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthMethodTerminal.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthMethodTerminal _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthMethodTerminal(
    methodId: AcpJson.readRequired<AuthMethodId>(
      map,
      'methodId',
      AcpJson.expectString,
      parentPath: path,
    ),
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    args: AcpJson.readWithDefault<List<String>>(
      map,
      'args',
      AcpJson.expectStringList,
      () => const <String>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    env: AcpJson.readWithDefault<List<EnvVariable>>(
      map,
      'env',
      (v, p) =>
          AcpJson.expectList<EnvVariable>(v, EnvVariable.fromJson, path: p),
      () => const <EnvVariable>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'methodId',
    'name',
    'description',
    'args',
    'env',
    '_meta',
  };

  /// Unique identifier for this authentication method.
  final AuthMethodId methodId;

  /// Human-readable name of the authentication method, shown to users as plain text.
  final String name;

  /// Optional human-readable description of this authentication method.
  /// May contain Markdown.
  ///
  /// Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// Additional arguments to append to the configured Agent invocation for terminal auth.
  final List<String> args;

  /// Additional environment variables to set on the configured Agent invocation for terminal auth.
  /// Names SHOULD be unique, and otherwise the last entry wins. These values override
  /// same-named variables in the base launch configuration.
  final List<EnvVariable> env;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'methodId': methodId,
    'name': name,
    if (description != null) 'description': description!,
    'args': args,
    'env': env.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  AuthMethodTerminal copyWith({
    AuthMethodId? methodId,
    String? name,
    Object? description = acpUnset,
    List<String>? args,
    List<EnvVariable>? env,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthMethodTerminal(
    methodId: methodId ?? this.methodId,
    name: name ?? this.name,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    args: args ?? this.args,
    env: env ?? this.env,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthMethodTerminal &&
          AcpJson.deepEquals(other.methodId, methodId) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.args, args) &&
          AcpJson.deepEquals(other.env, env) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(methodId),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(args),
    AcpJson.deepHash(env),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AuthMethodTerminal(methodId: $methodId, name: $name, description: $description, args: $args, env: $env, meta: $meta)';
}

/// The Agent's authentication state.
///
/// It says whether the user needs to sign in before the Agent can start a session.
///
/// See protocol docs: [States](https://agentclientprotocol.com/protocol/v2/authentication#states)
extension type const AuthState(String value) {
  factory AuthState.fromJson(Object? json, [String path = r'$']) =>
      AuthState(AcpJson.expectString(json, path));

  /// Credentials are configured. This does not guarantee that they are valid.
  static const AuthState authenticated = AuthState('authenticated');

  /// The user needs to sign in. This includes credentials that are missing,
  /// expired, or known to be invalid.
  static const AuthState unauthenticated = AuthState('unauthenticated');

  /// No authentication is needed, for example because the Agent uses a local model.
  static const AuthState notRequired = AuthState('not_required');

  /// The Agent cannot currently determine the state.
  static const AuthState unknown = AuthState('unknown');

  /// All specification-defined values for [AuthState].
  static const List<AuthState> values = <AuthState>[
    authenticated,
    unauthenticated,
    notRequired,
    unknown,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Authentication status capabilities supported by the Agent.
///
/// Supplying `{}` means the Agent supports the `auth/status` method and can send
/// `auth/status_update` notifications.
///
/// See protocol docs: [Authentication status](https://agentclientprotocol.com/protocol/v2/authentication#authentication-status)
final class AuthStatusCapabilities {
  const AuthStatusCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthStatusCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthStatusCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthStatusCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  AuthStatusCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthStatusCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthStatusCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'AuthStatusCapabilities(meta: $meta)';
}

/// Request parameters for the `auth/status` method.
///
/// Asks the Agent for its current authentication status. The request has no
/// parameters of its own.
///
/// Clients MUST NOT call this method unless the Agent advertises the `auth.status`
/// capability. Agents MUST NOT change any state when they handle it, and MUST NOT
/// reject it with `-32000` (Authentication required), because Clients call it to
/// learn whether authentication is required.
///
/// See protocol docs: [Querying the status](https://agentclientprotocol.com/protocol/v2/authentication#querying-the-status)
final class AuthStatusRequest {
  const AuthStatusRequest({this.meta, this.extra = const <String, Object?>{}});

  factory AuthStatusRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthStatusRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthStatusRequest(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  AuthStatusRequest copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthStatusRequest(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthStatusRequest &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'AuthStatusRequest(meta: $meta)';
}

/// Response to the `auth/status` method.
///
/// Reports whether the user needs to sign in and which accounts the Agent uses.
///
/// See protocol docs: [Querying the status](https://agentclientprotocol.com/protocol/v2/authentication#querying-the-status)
final class AuthStatusResponse {
  const AuthStatusResponse({
    required this.state,
    this.accounts,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthStatusResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthStatusResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthStatusResponse(
    state: AcpJson.readRequired<AuthState>(
      map,
      'state',
      AuthState.fromJson,
      parentPath: path,
    ),
    accounts: AcpJson.readOptional<List<AuthAccount>>(
      map,
      'accounts',
      (v, p) => AcpJson.expectList<AuthAccount>(
        v,
        AuthAccount.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'state', 'accounts', '_meta'};

  /// Whether the Agent can start a session without the user signing in first.
  ///
  /// Clients use this field to decide whether to offer sign-in. Clients MUST treat
  /// a value they do not recognize as `unknown`.
  final AuthState state;

  /// The accounts and credentials the Agent has configured, for display only.
  ///
  /// Optional. Omitted and empty are equivalent and mean no accounts are reported.
  /// Agents that hold several accounts or credentials SHOULD list each of them and
  /// mark the ones in use with `active`.
  final List<AuthAccount>? accounts;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'state': state.toJson(),
    if (accounts != null)
      'accounts': accounts!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  AuthStatusResponse copyWith({
    AuthState? state,
    Object? accounts = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthStatusResponse(
    state: state ?? this.state,
    accounts: identical(accounts, acpUnset)
        ? this.accounts
        : accounts as List<AuthAccount>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthStatusResponse &&
          AcpJson.deepEquals(other.state, state) &&
          AcpJson.deepEquals(other.accounts, accounts) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(state),
    AcpJson.deepHash(accounts),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AuthStatusResponse(state: $state, accounts: $accounts, meta: $meta)';
}

/// Notification the Agent sends when its authentication status changes.
///
/// Each notification has the same fields as an `auth/status` result. It is a
/// complete snapshot that replaces the status the Client holds for the
/// whole connection.
///
/// Agents that advertise `auth.status` MAY send `auth/status_update` at any
/// time after `initialize`.
///
/// After the first snapshot, the Agent SHOULD send an update only if the new
/// snapshot differs from the previous one. The previous snapshot is the
/// `auth/status` result or `auth/status_update` notification the Agent sent
/// most recently on the same connection.
///
/// See protocol docs: [Status updates](https://agentclientprotocol.com/protocol/v2/authentication#status-updates)
final class AuthStatusUpdateNotification {
  const AuthStatusUpdateNotification({
    required this.state,
    this.accounts,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthStatusUpdateNotification.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static AuthStatusUpdateNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthStatusUpdateNotification(
    state: AcpJson.readRequired<AuthState>(
      map,
      'state',
      AuthState.fromJson,
      parentPath: path,
    ),
    accounts: AcpJson.readOptional<List<AuthAccount>>(
      map,
      'accounts',
      (v, p) => AcpJson.expectList<AuthAccount>(
        v,
        AuthAccount.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'state', 'accounts', '_meta'};

  /// Whether the Agent can start a session without the user signing in first.
  ///
  /// Clients use this field to decide whether to offer sign-in. Clients MUST treat
  /// a value they do not recognize as `unknown`.
  final AuthState state;

  /// The accounts and credentials the Agent has configured, for display only.
  ///
  /// Optional. Omitted and empty are equivalent and mean no accounts are reported.
  /// Agents that hold several accounts or credentials SHOULD list each of them and
  /// mark the ones in use with `active`.
  final List<AuthAccount>? accounts;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'state': state.toJson(),
    if (accounts != null)
      'accounts': accounts!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  AuthStatusUpdateNotification copyWith({
    AuthState? state,
    Object? accounts = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthStatusUpdateNotification(
    state: state ?? this.state,
    accounts: identical(accounts, acpUnset)
        ? this.accounts
        : accounts as List<AuthAccount>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthStatusUpdateNotification &&
          AcpJson.deepEquals(other.state, state) &&
          AcpJson.deepEquals(other.accounts, accounts) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(state),
    AcpJson.deepHash(accounts),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AuthStatusUpdateNotification(state: $state, accounts: $accounts, meta: $meta)';
}

/// A command the Agent advertises to the Client.
///
/// The `type` field acts as the discriminator in the serialized JSON form.
sealed class AvailableCommand {
  const AvailableCommand();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory AvailableCommand.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'command':
        return AvailableCommandCommand.fromJson(map, path);
      default:
        return AvailableCommandUnknown.fromJson(map, path);
    }
  }
}

/// A slash command the user can invoke by including it in a prompt.
final class AvailableCommandCommand extends AvailableCommand {
  const AvailableCommandCommand(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory AvailableCommandCommand.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return AvailableCommandCommand(
      Command._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final Command value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'command';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'command',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvailableCommandCommand &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'AvailableCommandCommand(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [AvailableCommand] variants.
final class AvailableCommandUnknown extends AvailableCommand {
  const AvailableCommandUnknown({this.discriminator, required this.rawJson});

  factory AvailableCommandUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return AvailableCommandUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvailableCommandUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'AvailableCommandUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// The input specification for a command.
sealed class AvailableCommandInput {
  const AvailableCommandInput();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory AvailableCommandInput.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'text':
        return AvailableCommandInputText.fromJson(map, path);
      default:
        return AvailableCommandInputUnknown.fromJson(map, path);
    }
  }
}

/// All text after the command name and the whitespace following it is provided as input.
final class AvailableCommandInputText extends AvailableCommandInput {
  const AvailableCommandInputText(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory AvailableCommandInputText.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return AvailableCommandInputText(
      TextCommandInput._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final TextCommandInput value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'text';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'text',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvailableCommandInputText &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'AvailableCommandInputText(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [AvailableCommandInput] variants.
final class AvailableCommandInputUnknown extends AvailableCommandInput {
  const AvailableCommandInputUnknown({
    this.discriminator,
    required this.rawJson,
  });

  factory AvailableCommandInputUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return AvailableCommandInputUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvailableCommandInputUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'AvailableCommandInputUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Available commands are ready or have changed
final class AvailableCommandsUpdate {
  const AvailableCommandsUpdate({
    required this.availableCommands,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AvailableCommandsUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static AvailableCommandsUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AvailableCommandsUpdate(
    availableCommands: AcpJson.readRequired<List<AvailableCommand>>(
      map,
      'availableCommands',
      (v, p) => AcpJson.expectList<AvailableCommand>(
        v,
        AvailableCommand.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'availableCommands', '_meta'};

  /// Commands the Agent can execute.
  final List<AvailableCommand> availableCommands;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'availableCommands': availableCommands
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  AvailableCommandsUpdate copyWith({
    List<AvailableCommand>? availableCommands,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AvailableCommandsUpdate(
    availableCommands: availableCommands ?? this.availableCommands,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvailableCommandsUpdate &&
          AcpJson.deepEquals(other.availableCommands, availableCommands) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(availableCommands),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AvailableCommandsUpdate(availableCommands: $availableCommands, meta: $meta)';
}

/// A listed subagent session associated with this session through `subagent_update`.
final class BackgroundSubagent {
  const BackgroundSubagent({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory BackgroundSubagent.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static BackgroundSubagent _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => BackgroundSubagent(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'sessionId', '_meta'};

  /// The ID of the listed session.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  BackgroundSubagent copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => BackgroundSubagent(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackgroundSubagent &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'BackgroundSubagent(sessionId: $sessionId, meta: $meta)';
}

/// A listed terminal running in the background.
final class BackgroundTerminal {
  const BackgroundTerminal({
    required this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory BackgroundTerminal.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static BackgroundTerminal _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => BackgroundTerminal(
    terminalId: AcpJson.readRequired<TerminalId>(
      map,
      'terminalId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'terminalId', '_meta'};

  /// The ID of the listed terminal.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'terminalId': terminalId,
    if (meta != null) '_meta': meta!,
  };

  BackgroundTerminal copyWith({
    TerminalId? terminalId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => BackgroundTerminal(
    terminalId: terminalId ?? this.terminalId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackgroundTerminal &&
          AcpJson.deepEquals(other.terminalId, terminalId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(terminalId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'BackgroundTerminal(terminalId: $terminalId, meta: $meta)';
}

/// A listed tool call whose work continues in the background.
final class BackgroundToolCall {
  const BackgroundToolCall({
    required this.toolCallId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory BackgroundToolCall.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static BackgroundToolCall _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => BackgroundToolCall(
    toolCallId: AcpJson.readRequired<ToolCallId>(
      map,
      'toolCallId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'toolCallId', '_meta'};

  /// The ID of the listed tool call.
  final ToolCallId toolCallId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'toolCallId': toolCallId,
    if (meta != null) '_meta': meta!,
  };

  BackgroundToolCall copyWith({
    ToolCallId? toolCallId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => BackgroundToolCall(
    toolCallId: toolCallId ?? this.toolCallId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackgroundToolCall &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'BackgroundToolCall(toolCallId: $toolCallId, meta: $meta)';
}

/// An item in the `background` list of a `state_update` snapshot.
/// Each item identifies work that continues independently of foreground work.
///
/// The Agent MUST announce each item before the first snapshot that lists it.
/// The Agent MUST keep a listed terminal or tool call in each new `background`
/// list until the work ends or moves to the foreground.
///
/// While foreground work waits for an item, the Agent leaves that item out of
/// `background`. If the work continues independently after the wait, the Agent
/// lists it again.
///
/// When a listed terminal exits or a listed tool call ends, the Agent MUST
/// report the terminal's `exitStatus` or the tool call's final status before
/// the snapshot that removes the item.
///
/// The Agent lists a background process as a terminal. If that process is the
/// only remaining work for a tool call, the Agent MUST NOT also list the call.
///
/// See protocol docs: [Background Work](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#background-work)
sealed class BackgroundWork {
  const BackgroundWork();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory BackgroundWork.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'terminal':
        return BackgroundWorkTerminal.fromJson(map, path);
      case 'tool_call':
        return BackgroundWorkToolCall.fromJson(map, path);
      case 'subagent':
        return BackgroundWorkSubagent.fromJson(map, path);
      default:
        return BackgroundWorkUnknown.fromJson(map, path);
    }
  }
}

/// A process that keeps running after its tool call returned control to the model.
/// Live until its `terminal_update` reports `exitStatus`.
final class BackgroundWorkTerminal extends BackgroundWork {
  const BackgroundWorkTerminal(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory BackgroundWorkTerminal.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return BackgroundWorkTerminal(
      BackgroundTerminal._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final BackgroundTerminal value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'terminal';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'terminal',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackgroundWorkTerminal &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'BackgroundWorkTerminal(value: $value, extra: $extra)';
}

/// Work without a process of its own, such as a watcher, a workflow, or
/// a scheduled wakeup. A background tool call stays listed even when its
/// status is `pending` or `paused`.
final class BackgroundWorkToolCall extends BackgroundWork {
  const BackgroundWorkToolCall(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory BackgroundWorkToolCall.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return BackgroundWorkToolCall(
      BackgroundToolCall._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final BackgroundToolCall value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'tool_call';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'tool_call',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackgroundWorkToolCall &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'BackgroundWorkToolCall(value: $value, extra: $extra)';
}

/// A detached subagent session that has anything running: its state is not `idle`, or
/// its own `background` list is non-empty or not reported.
final class BackgroundWorkSubagent extends BackgroundWork {
  const BackgroundWorkSubagent(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory BackgroundWorkSubagent.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return BackgroundWorkSubagent(
      BackgroundSubagent._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final BackgroundSubagent value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'subagent';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'subagent',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackgroundWorkSubagent &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'BackgroundWorkSubagent(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [BackgroundWork] variants.
final class BackgroundWorkUnknown extends BackgroundWork {
  const BackgroundWorkUnknown({this.discriminator, required this.rawJson});

  factory BackgroundWorkUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return BackgroundWorkUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackgroundWorkUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'BackgroundWorkUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Binary resource contents.
final class BlobResourceContents {
  const BlobResourceContents({
    required this.blob,
    required this.uri,
    this.mimeType,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory BlobResourceContents.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static BlobResourceContents _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => BlobResourceContents(
    blob: AcpJson.readRequired<String>(
      map,
      'blob',
      AcpJson.expectString,
      parentPath: path,
    ),
    uri: AcpJson.readRequired<String>(
      map,
      'uri',
      AcpJson.expectString,
      parentPath: path,
    ),
    mimeType: AcpJson.readOptional<MediaType>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'blob',
    'uri',
    'mimeType',
    '_meta',
  };

  /// Base64-encoded bytes for a binary resource payload.
  final String blob;

  /// URI associated with this resource or media payload.
  final String uri;

  /// MIME type describing the encoded media payload.
  ///
  /// Omitted and `null` are equivalent and mean the MIME type is not specified.
  final MediaType? mimeType;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'blob': blob,
    'uri': uri,
    if (mimeType != null) 'mimeType': mimeType!,
    if (meta != null) '_meta': meta!,
  };

  BlobResourceContents copyWith({
    String? blob,
    String? uri,
    Object? mimeType = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => BlobResourceContents(
    blob: blob ?? this.blob,
    uri: uri ?? this.uri,
    mimeType: identical(mimeType, acpUnset)
        ? this.mimeType
        : mimeType as MediaType?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlobResourceContents &&
          AcpJson.deepEquals(other.blob, blob) &&
          AcpJson.deepEquals(other.uri, uri) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(blob),
    AcpJson.deepHash(uri),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'BlobResourceContents(blob: $blob, uri: $uri, mimeType: $mimeType, meta: $meta)';
}

/// Schema for boolean properties in an elicitation form.
final class BooleanPropertySchema {
  const BooleanPropertySchema({
    this.title,
    this.description,
    this.defaultField,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory BooleanPropertySchema.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static BooleanPropertySchema _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => BooleanPropertySchema(
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    defaultField: AcpJson.readOptional<bool>(
      map,
      'default',
      AcpJson.expectBool,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'title',
    'description',
    'default',
    '_meta',
  };

  /// Optional plain-text label for this field in the form.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Plain-text help for the user filling out this field.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// Default value.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no default value is provided.
  final bool? defaultField;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (title != null) 'title': title!,
    if (description != null) 'description': description!,
    if (defaultField != null) 'default': defaultField!,
    if (meta != null) '_meta': meta!,
  };

  BooleanPropertySchema copyWith({
    Object? title = acpUnset,
    Object? description = acpUnset,
    Object? defaultField = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => BooleanPropertySchema(
    title: identical(title, acpUnset) ? this.title : title as String?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    defaultField: identical(defaultField, acpUnset)
        ? this.defaultField
        : defaultField as bool?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BooleanPropertySchema &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.defaultField, defaultField) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(defaultField),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'BooleanPropertySchema(title: $title, description: $description, defaultField: $defaultField, meta: $meta)';
}

/// Notification to cancel an ongoing request.
///
/// See protocol docs: [Request Cancellation](https://agentclientprotocol.com/protocol/v2/cancellation)
final class CancelRequestNotification {
  const CancelRequestNotification({
    required this.requestId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CancelRequestNotification.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static CancelRequestNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CancelRequestNotification(
    requestId: AcpJson.readRequired<RequestId>(
      map,
      'requestId',
      RequestId.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'requestId', '_meta'};

  /// The ID of the request to cancel: a request that the sender of this notification issued.
  /// Receivers match it only against requests they received from that sender.
  final RequestId requestId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'requestId': requestId.toJson(),
    if (meta != null) '_meta': meta!,
  };

  CancelRequestNotification copyWith({
    RequestId? requestId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CancelRequestNotification(
    requestId: requestId ?? this.requestId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancelRequestNotification &&
          AcpJson.deepEquals(other.requestId, requestId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(requestId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CancelRequestNotification(requestId: $requestId, meta: $meta)';
}

/// Cancels the named session's active foreground work and earlier prompts not yet inserted.
/// It does not cancel later submissions or work in the session's latest `background` list.
///
/// See protocol docs: [Cancellation](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#cancellation)
final class CancelSessionNotification {
  const CancelSessionNotification({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CancelSessionNotification.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static CancelSessionNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CancelSessionNotification(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'sessionId', '_meta'};

  /// The ID of the session whose foreground work to cancel.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  CancelSessionNotification copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CancelSessionNotification(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancelSessionNotification &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CancelSessionNotification(sessionId: $sessionId, meta: $meta)';
}

/// Request parameters for cancelling one terminal.
///
/// The Client MUST NOT send `terminal/cancel` unless the terminal currently
/// advertises `capabilities.cancel`.
///
/// An empty result means the Agent accepted the request. The process can
/// still be running. The Agent confirms that it has stopped by setting
/// `exitStatus` in a `terminal_update`.
///
/// An Agent that implements `terminal/cancel` MUST respond with `-32602` (Invalid params)
/// if the terminal is unknown, has exited, or cannot be cancelled.
/// This includes a terminal that does not advertise `capabilities.cancel`.
///
/// Cancelling a terminal does not release it, change the status of a tool
/// call that references it, or change the foreground state by itself.
///
/// See protocol docs: [Cancelling terminals](https://agentclientprotocol.com/protocol/v2/tool-calls#cancelling-terminals)
final class CancelTerminalRequest {
  const CancelTerminalRequest({
    required this.sessionId,
    required this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CancelTerminalRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CancelTerminalRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CancelTerminalRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    terminalId: AcpJson.readRequired<TerminalId>(
      map,
      'terminalId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'terminalId',
    '_meta',
  };

  /// The ID of the session that owns the terminal.
  final SessionId sessionId;

  /// The ID of the terminal to cancel.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'terminalId': terminalId,
    if (meta != null) '_meta': meta!,
  };

  CancelTerminalRequest copyWith({
    SessionId? sessionId,
    TerminalId? terminalId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CancelTerminalRequest(
    sessionId: sessionId ?? this.sessionId,
    terminalId: terminalId ?? this.terminalId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancelTerminalRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.terminalId, terminalId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(terminalId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CancelTerminalRequest(sessionId: $sessionId, terminalId: $terminalId, meta: $meta)';
}

/// Response from cancelling a terminal.
final class CancelTerminalResponse {
  const CancelTerminalResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CancelTerminalResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CancelTerminalResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CancelTerminalResponse(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  CancelTerminalResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CancelTerminalResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancelTerminalResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'CancelTerminalResponse(meta: $meta)';
}

/// Request parameters for cancelling one tool call.
///
/// The Client MUST NOT send `tool_call/cancel` unless the tool call currently
/// advertises `capabilities.cancel`.
///
/// An empty result means the Agent accepted the request. The tool call can
/// still be running. A `tool_call_update` reports the final status, usually
/// `cancelled`. If the work finished first, the Agent MAY report `completed`
/// or `failed`.
///
/// An Agent that implements `tool_call/cancel` MUST respond with `-32602` (Invalid params)
/// if the tool call is unknown, has a final status, or cannot be cancelled.
/// This includes a tool call that does not advertise `capabilities.cancel`.
///
/// Cancelling a tool call does not change the foreground state by itself.
///
/// See protocol docs: [Cancelling tool calls](https://agentclientprotocol.com/protocol/v2/tool-calls#cancelling-tool-calls)
final class CancelToolCallRequest {
  const CancelToolCallRequest({
    required this.sessionId,
    required this.toolCallId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CancelToolCallRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CancelToolCallRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CancelToolCallRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    toolCallId: AcpJson.readRequired<ToolCallId>(
      map,
      'toolCallId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'toolCallId',
    '_meta',
  };

  /// The ID of the session that owns the tool call.
  final SessionId sessionId;

  /// The ID of the tool call to cancel.
  final ToolCallId toolCallId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'toolCallId': toolCallId,
    if (meta != null) '_meta': meta!,
  };

  CancelToolCallRequest copyWith({
    SessionId? sessionId,
    ToolCallId? toolCallId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CancelToolCallRequest(
    sessionId: sessionId ?? this.sessionId,
    toolCallId: toolCallId ?? this.toolCallId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancelToolCallRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CancelToolCallRequest(sessionId: $sessionId, toolCallId: $toolCallId, meta: $meta)';
}

/// Response from cancelling a tool call.
final class CancelToolCallResponse {
  const CancelToolCallResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CancelToolCallResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CancelToolCallResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CancelToolCallResponse(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  CancelToolCallResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CancelToolCallResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancelToolCallResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'CancelToolCallResponse(meta: $meta)';
}

/// The request was not approved and no option was selected.
final class CancelledPermissionOutcome {
  const CancelledPermissionOutcome({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CancelledPermissionOutcome.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static CancelledPermissionOutcome _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CancelledPermissionOutcome(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  CancelledPermissionOutcome copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CancelledPermissionOutcome(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancelledPermissionOutcome &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'CancelledPermissionOutcome(meta: $meta)';
}

/// Authentication capabilities supported by the Client.
///
/// Advertised during initialization to inform the Agent which authentication
/// method types the Client can handle. This governs opt-in types that require
/// additional Client-side support.
final class ClientAuthCapabilities {
  const ClientAuthCapabilities({
    this.terminal,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ClientAuthCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ClientAuthCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ClientAuthCapabilities(
    terminal: AcpJson.readOptional<TerminalAuthCapabilities>(
      map,
      'terminal',
      TerminalAuthCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'terminal', '_meta'};

  /// Whether the Client supports `terminal` authentication methods.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Client does not advertise support.
  /// Supplying `{}` means the Client can reproduce the configured Agent
  /// invocation in an interactive terminal, and the Agent MAY include
  /// `terminal` entries in its authentication methods.
  final TerminalAuthCapabilities? terminal;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (terminal != null) 'terminal': terminal!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ClientAuthCapabilities copyWith({
    Object? terminal = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ClientAuthCapabilities(
    terminal: identical(terminal, acpUnset)
        ? this.terminal
        : terminal as TerminalAuthCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientAuthCapabilities &&
          AcpJson.deepEquals(other.terminal, terminal) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(terminal),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ClientAuthCapabilities(terminal: $terminal, meta: $meta)';
}

/// Capabilities supported by the Client.
///
/// Advertised during initialization to inform the Agent about
/// available features and methods.
///
/// See protocol docs: [Client Capabilities](https://agentclientprotocol.com/protocol/v2/initialization#client-capabilities)
final class ClientCapabilities {
  const ClientCapabilities({
    this.auth,
    this.elicitation,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ClientCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ClientCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ClientCapabilities(
    auth: AcpJson.readOptional<ClientAuthCapabilities>(
      map,
      'auth',
      ClientAuthCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    elicitation: AcpJson.readOptional<ElicitationCapabilities>(
      map,
      'elicitation',
      ElicitationCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'auth',
    'elicitation',
    '_meta',
  };

  /// Authentication capabilities supported by the Client.
  /// Determines which authentication method types the Agent can include
  /// in its `InitializeResponse`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Client does not advertise any
  /// authentication-method extensions.
  final ClientAuthCapabilities? auth;

  /// Elicitation capabilities supported by the Client.
  /// Determines which elicitation modes the Agent can use.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Client does not advertise
  /// elicitation support.
  final ElicitationCapabilities? elicitation;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (auth != null) 'auth': auth!.toJson(),
    if (elicitation != null) 'elicitation': elicitation!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ClientCapabilities copyWith({
    Object? auth = acpUnset,
    Object? elicitation = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ClientCapabilities(
    auth: identical(auth, acpUnset)
        ? this.auth
        : auth as ClientAuthCapabilities?,
    elicitation: identical(elicitation, acpUnset)
        ? this.elicitation
        : elicitation as ElicitationCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientCapabilities &&
          AcpJson.deepEquals(other.auth, auth) &&
          AcpJson.deepEquals(other.elicitation, elicitation) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(auth),
    AcpJson.deepHash(elicitation),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ClientCapabilities(auth: $auth, elicitation: $elicitation, meta: $meta)';
}

/// A JSON-RPC notification object.
final class ClientNotification {
  const ClientNotification({
    required this.method,
    this.params,
    this.extra = const <String, Object?>{},
  });

  factory ClientNotification.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ClientNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ClientNotification(
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: map['params'],
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'method', 'params'};

  /// The notification method name.
  final String method;

  /// Method-specific notification parameters.
  final Object? params;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'method': method,
    if (params != null) 'params': params!,
  };

  ClientNotification copyWith({
    String? method,
    Object? params = acpUnset,
    Map<String, Object?>? extra,
  }) => ClientNotification(
    method: method ?? this.method,
    params: identical(params, acpUnset) ? this.params : params as Object?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientNotification &&
          AcpJson.deepEquals(other.method, method) &&
          AcpJson.deepEquals(other.params, params) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(method),
    AcpJson.deepHash(params),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'ClientNotification(method: $method, params: $params)';
}

/// A JSON-RPC request object.
final class ClientRequest {
  const ClientRequest({
    required this.id,
    required this.method,
    this.params,
    this.extra = const <String, Object?>{},
  });

  factory ClientRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ClientRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ClientRequest(
    id: AcpJson.readRequired<RequestId>(
      map,
      'id',
      RequestId.fromJson,
      parentPath: path,
    ),
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: map['params'],
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'id', 'method', 'params'};

  /// The request id used to correlate the matching response.
  final RequestId id;

  /// The method name to invoke.
  final String method;

  /// Method-specific request parameters.
  final Object? params;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id.toJson(),
    'method': method,
    if (params != null) 'params': params!,
  };

  ClientRequest copyWith({
    RequestId? id,
    String? method,
    Object? params = acpUnset,
    Map<String, Object?>? extra,
  }) => ClientRequest(
    id: id ?? this.id,
    method: method ?? this.method,
    params: identical(params, acpUnset) ? this.params : params as Object?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientRequest &&
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.method, method) &&
          AcpJson.deepEquals(other.params, params) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(method),
    AcpJson.deepHash(params),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ClientRequest(id: $id, method: $method, params: $params)';
}

/// A JSON-RPC response object.
sealed class ClientResponse {
  const ClientResponse();

  Map<String, Object?> toJson();

  factory ClientResponse.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    if (map.containsKey('id') && map.containsKey('result')) {
      try {
        return ClientResponseResult.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    if (map.containsKey('id') && map.containsKey('error')) {
      try {
        return ClientResponseError.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    return ClientResponseUnknown.fromJson(map, path);
  }
}

/// A successful JSON-RPC response.
final class ClientResponseResult extends ClientResponse {
  const ClientResponseResult({
    required this.id,
    this.result,
    this.extra = const <String, Object?>{},
  });

  factory ClientResponseResult.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ClientResponseResult(
      id: AcpJson.readRequired<RequestId>(
        map,
        'id',
        RequestId.fromJson,
        parentPath: path,
      ),
      result: AcpJson.readRequired<Object?>(
        map,
        'result',
        (v, _) => v,
        parentPath: path,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{'id', 'result'};

  /// The id of the request this response answers.
  final RequestId id;

  /// Method-specific response data.
  final Object? result;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id.toJson(),
    if (result != null) 'result': result!,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientResponseResult &&
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.result, result) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(result),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'ClientResponseResult(id: $id, result: $result)';
}

/// A failed JSON-RPC response.
final class ClientResponseError extends ClientResponse {
  const ClientResponseError({
    this.id,
    required this.error,
    this.extra = const <String, Object?>{},
  });

  factory ClientResponseError.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ClientResponseError(
      id: AcpJson.readRequired<Object?>(
        map,
        'id',
        (v, _) => v,
        parentPath: path,
      ),
      error: AcpJson.readRequired<Error>(
        map,
        'error',
        Error.fromJson,
        parentPath: path,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{'id', 'error'};

  /// The id of the request this response answers.
  ///
  /// Required. `null` only when the request's id could not be determined, such as
  /// for a parse error or an invalid request.
  final Object? id;

  /// Method-specific error data.
  final Error error;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (id != null) 'id': id!,
    'error': error.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientResponseError &&
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.error, error) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(error),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'ClientResponseError(id: $id, error: $error)';
}

/// Forward-compatible fallback for unrecognized [ClientResponse] values.
final class ClientResponseUnknown extends ClientResponse {
  const ClientResponseUnknown({required this.rawJson});

  factory ClientResponseUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ClientResponseUnknown(
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientResponseUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'ClientResponseUnknown($rawJson)';
}

/// Request parameters for closing an active session.
///
/// The Agent MUST cancel any ongoing work related to the session as if `session/cancel`
/// was called, then free the resources associated with the session. Unlike `session/cancel`,
/// closing also stops the session's background work. After the close response, the Agent
/// sends no notifications or requests for the session on that connection. It still
/// answers `session/prompt` requests that were pending.
///
/// Closing a session that does not exist or is not active SHOULD succeed, and Clients SHOULD
/// treat a `-32002` response as a successful close.
///
/// When closing cancels active foreground work, the Agent MUST send the final
/// updates for that work and the idle `state_update` with `stopReason: "cancelled"`
/// before responding successfully to `session/close`. Closing an idle session
/// does not itself require another idle update.
///
/// Closing also cancels pending `session/prompt` requests whose messages have not
/// been inserted, including held prompts. If closing prevents a prompt's user message from being inserted, the
/// Agent MUST answer that request with `-32800` (Request cancelled). If the message
/// has already been inserted, the Agent MUST respond successfully with its
/// `messageId`. Prompt responses need not precede the close response.
final class CloseSessionRequest {
  const CloseSessionRequest({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CloseSessionRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CloseSessionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CloseSessionRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'sessionId', '_meta'};

  /// The ID of the session to close.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  CloseSessionRequest copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CloseSessionRequest(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CloseSessionRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CloseSessionRequest(sessionId: $sessionId, meta: $meta)';
}

/// Response from closing a session.
final class CloseSessionResponse {
  const CloseSessionResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CloseSessionResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CloseSessionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CloseSessionResponse(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  CloseSessionResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CloseSessionResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CloseSessionResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'CloseSessionResponse(meta: $meta)';
}

/// A slash command the user can invoke by including it in a prompt.
///
/// The `type` discriminator value is `command`.
final class Command {
  const Command({
    required this.name,
    required this.description,
    this.input,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Command.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Command _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Command(
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    description: AcpJson.readRequired<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
    ),
    input: AcpJson.readOptional<AvailableCommandInput>(
      map,
      'input',
      AvailableCommandInput.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'name',
    'description',
    'input',
    '_meta',
  };

  /// Plain-text command name without the leading `/`, such as `create_plan` or `research_codebase`.
  ///
  /// MUST NOT contain whitespace and MUST be unique within the command list.
  final String name;

  /// Human-readable description of what the command does.
  /// May contain Markdown.
  final String description;

  /// Input for the command if required
  ///
  /// Omitted and `null` are equivalent and mean the command takes no input.
  final AvailableCommandInput? input;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'name': name,
    'description': description,
    if (input != null) 'input': input!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  Command copyWith({
    String? name,
    String? description,
    Object? input = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Command(
    name: name ?? this.name,
    description: description ?? this.description,
    input: identical(input, acpUnset)
        ? this.input
        : input as AvailableCommandInput?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Command &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.input, input) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(input),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'Command(name: $name, description: $description, input: $input, meta: $meta)';
}

/// Permission request details for a command.
final class CommandPermissionSubject {
  const CommandPermissionSubject({
    required this.command,
    required this.cwd,
    this.toolCallId,
    this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CommandPermissionSubject.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static CommandPermissionSubject _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CommandPermissionSubject(
    command: AcpJson.readRequired<String>(
      map,
      'command',
      AcpJson.expectString,
      parentPath: path,
    ),
    cwd: AcpJson.readRequired<AbsolutePath>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    toolCallId: AcpJson.readOptional<ToolCallId>(
      map,
      'toolCallId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    terminalId: AcpJson.readOptional<TerminalId>(
      map,
      'terminalId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'command',
    'cwd',
    'toolCallId',
    'terminalId',
    '_meta',
  };

  /// The command that would be run if permission is granted.
  final String command;

  /// The absolute working directory for the command.
  final AbsolutePath cwd;

  /// The associated tool call, when known. Omitted and `null` are equivalent.
  final ToolCallId? toolCallId;

  /// The associated terminal, when already known. Omitted and `null` are equivalent.
  final TerminalId? terminalId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'command': command,
    'cwd': cwd,
    if (toolCallId != null) 'toolCallId': toolCallId!,
    if (terminalId != null) 'terminalId': terminalId!,
    if (meta != null) '_meta': meta!,
  };

  CommandPermissionSubject copyWith({
    String? command,
    AbsolutePath? cwd,
    Object? toolCallId = acpUnset,
    Object? terminalId = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CommandPermissionSubject(
    command: command ?? this.command,
    cwd: cwd ?? this.cwd,
    toolCallId: identical(toolCallId, acpUnset)
        ? this.toolCallId
        : toolCallId as ToolCallId?,
    terminalId: identical(terminalId, acpUnset)
        ? this.terminalId
        : terminalId as TerminalId?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CommandPermissionSubject &&
          AcpJson.deepEquals(other.command, command) &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.terminalId, terminalId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(command),
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(terminalId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CommandPermissionSubject(command: $command, cwd: $cwd, toolCallId: $toolCallId, terminalId: $terminalId, meta: $meta)';
}

/// Unique identifier for a context compaction within a session.
typedef CompactionId = String;

/// Lifecycle state of a context compaction.
extension type const CompactionStatus(String value) {
  factory CompactionStatus.fromJson(Object? json, [String path = r'$']) =>
      CompactionStatus(AcpJson.expectString(json, path));

  /// Compaction has started and has not finished.
  static const CompactionStatus inProgress = CompactionStatus('in_progress');

  /// Compaction finished successfully.
  static const CompactionStatus completed = CompactionStatus('completed');

  /// Compaction finished unsuccessfully.
  static const CompactionStatus failed = CompactionStatus('failed');

  /// Compaction was cancelled before it finished.
  static const CompactionStatus cancelled = CompactionStatus('cancelled');

  /// All specification-defined values for [CompactionStatus].
  static const List<CompactionStatus> values = <CompactionStatus>[
    inProgress,
    completed,
    failed,
    cancelled,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// A content block appended to a compaction's summary. A first-seen ID creates
/// an in-progress compaction. Chunks append in receive order.
final class CompactionSummaryChunk {
  const CompactionSummaryChunk({
    required this.compactionId,
    required this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CompactionSummaryChunk.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CompactionSummaryChunk _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CompactionSummaryChunk(
    compactionId: AcpJson.readRequired<CompactionId>(
      map,
      'compactionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readRequired<ContentBlock>(
      map,
      'content',
      ContentBlock.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'compactionId',
    'content',
    '_meta',
  };

  /// ID of the compaction whose summary receives this content.
  final CompactionId compactionId;

  /// One content block to append.
  final ContentBlock content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  /// This metadata is scoped to the chunk and does not patch stored metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'compactionId': compactionId,
    'content': content.toJson(),
    if (meta != null) '_meta': meta!,
  };

  CompactionSummaryChunk copyWith({
    CompactionId? compactionId,
    ContentBlock? content,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CompactionSummaryChunk(
    compactionId: compactionId ?? this.compactionId,
    content: content ?? this.content,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompactionSummaryChunk &&
          AcpJson.deepEquals(other.compactionId, compactionId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(compactionId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CompactionSummaryChunk(compactionId: $compactionId, content: $content, meta: $meta)';
}

/// A context compaction upsert. The first notification fixes the compaction's
/// timeline position. Later updates with the same ID patch that entity in place.
///
/// Only `compactionId` is required. `status`, `summary`, `error`, and `_meta` have
/// patch semantics: omission leaves the stored value unchanged, `null` clears it
/// or resets it to its default, and a concrete value replaces it.
/// `summary: []` also clears the summary. A concrete `_meta` object patches the
/// stored metadata by top-level key instead of replacing it.
final class CompactionUpdate {
  const CompactionUpdate({
    required this.compactionId,
    this.status,
    this.summary,
    this.error,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CompactionUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CompactionUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CompactionUpdate(
    compactionId: AcpJson.readRequired<CompactionId>(
      map,
      'compactionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    status: AcpJson.readOptional<CompactionStatus>(
      map,
      'status',
      CompactionStatus.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    summary: AcpJson.readOptional<List<ContentBlock>>(
      map,
      'summary',
      (v, p) => AcpJson.expectList<ContentBlock>(
        v,
        ContentBlock.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    error: AcpJson.readOptional<String>(
      map,
      'error',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'compactionId',
    'status',
    'summary',
    'error',
    '_meta',
  };

  /// The Agent-owned ID of this compaction, unique within the session.
  final CompactionId compactionId;

  /// Current lifecycle status.
  ///
  /// Omission leaves the status unchanged, `null` resets it to `in_progress`, and a value
  /// replaces it. A new compaction starts as `in_progress`.
  final CompactionStatus? status;

  /// Complete replacement user-displayable summary content for the compaction.
  final List<ContentBlock>? summary;

  /// Human-readable details of a compaction error, in plain text.
  final String? error;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'compactionId': compactionId,
    if (status != null) 'status': status!.toJson(),
    if (summary != null)
      'summary': summary!.map<Object?>((item) => item.toJson()).toList(),
    if (error != null) 'error': error!,
    if (meta != null) '_meta': meta!,
  };

  CompactionUpdate copyWith({
    CompactionId? compactionId,
    Object? status = acpUnset,
    Object? summary = acpUnset,
    Object? error = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CompactionUpdate(
    compactionId: compactionId ?? this.compactionId,
    status: identical(status, acpUnset)
        ? this.status
        : status as CompactionStatus?,
    summary: identical(summary, acpUnset)
        ? this.summary
        : summary as List<ContentBlock>?,
    error: identical(error, acpUnset) ? this.error : error as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompactionUpdate &&
          AcpJson.deepEquals(other.compactionId, compactionId) &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.summary, summary) &&
          AcpJson.deepEquals(other.error, error) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(compactionId),
    AcpJson.deepHash(status),
    AcpJson.deepHash(summary),
    AcpJson.deepHash(error),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CompactionUpdate(compactionId: $compactionId, status: $status, summary: $summary, error: $error, meta: $meta)';
}

/// Notification sent by the Agent when a URL-based elicitation is complete.
///
/// This notification is not a foreground state update.
final class CompleteElicitationNotification {
  const CompleteElicitationNotification({
    required this.elicitationId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CompleteElicitationNotification.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static CompleteElicitationNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CompleteElicitationNotification(
    elicitationId: AcpJson.readRequired<ElicitationId>(
      map,
      'elicitationId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'elicitationId', '_meta'};

  /// The ID of the elicitation that completed.
  final ElicitationId elicitationId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'elicitationId': elicitationId,
    if (meta != null) '_meta': meta!,
  };

  CompleteElicitationNotification copyWith({
    ElicitationId? elicitationId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CompleteElicitationNotification(
    elicitationId: elicitationId ?? this.elicitationId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompleteElicitationNotification &&
          AcpJson.deepEquals(other.elicitationId, elicitationId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(elicitationId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CompleteElicitationNotification(elicitationId: $elicitationId, meta: $meta)';
}

/// Session configuration options have been updated.
final class ConfigOptionUpdate {
  const ConfigOptionUpdate({
    required this.configOptions,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ConfigOptionUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ConfigOptionUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ConfigOptionUpdate(
    configOptions: AcpJson.readRequired<List<SessionConfigOption>>(
      map,
      'configOptions',
      (v, p) => AcpJson.expectList<SessionConfigOption>(
        v,
        SessionConfigOption.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'configOptions', '_meta'};

  /// The full set of configuration options and their current values.
  final List<SessionConfigOption> configOptions;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'configOptions': configOptions
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  ConfigOptionUpdate copyWith({
    List<SessionConfigOption>? configOptions,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ConfigOptionUpdate(
    configOptions: configOptions ?? this.configOptions,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConfigOptionUpdate &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ConfigOptionUpdate(configOptions: $configOptions, meta: $meta)';
}

/// Standard content block (text, images, resources).
final class Content {
  const Content({
    required this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Content.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Content _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Content(
    content: AcpJson.readRequired<ContentBlock>(
      map,
      'content',
      ContentBlock.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'content', '_meta'};

  /// The actual content block.
  final ContentBlock content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'content': content.toJson(),
    if (meta != null) '_meta': meta!,
  };

  Content copyWith({
    ContentBlock? content,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Content(
    content: content ?? this.content,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Content &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'Content(content: $content, meta: $meta)';
}

/// Content blocks represent displayable information in the Agent Client Protocol.
///
/// Content blocks appear in:
/// - User prompts sent via `session/prompt`
/// - Language model output reported through `session/update` notifications as
///   message updates or streamed chunks
/// - Progress updates and results from tool calls
///
/// This structure is compatible with the Model Context Protocol (MCP), so Agents can
/// forward content from MCP tool outputs without transformation.
///
/// See protocol docs: [Content](https://agentclientprotocol.com/protocol/v2/content)
sealed class ContentBlock {
  const ContentBlock();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory ContentBlock.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'text':
        return ContentBlockText.fromJson(map, path);
      case 'image':
        return ContentBlockImage.fromJson(map, path);
      case 'audio':
        return ContentBlockAudio.fromJson(map, path);
      case 'resource_link':
        return ContentBlockResourceLink.fromJson(map, path);
      case 'resource':
        return ContentBlockResource.fromJson(map, path);
      default:
        return ContentBlockUnknown.fromJson(map, path);
    }
  }
}

/// Text content. May be plain text or formatted with Markdown.
///
/// All Agents MUST support text content blocks in prompts.
/// Clients SHOULD join adjacent text blocks without a separator before rendering.
/// Clients SHOULD render this text as CommonMark and MAY support GitHub Flavored Markdown
/// extensions.
final class ContentBlockText extends ContentBlock {
  const ContentBlockText(this.value, {this.extra = const <String, Object?>{}});

  factory ContentBlockText.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ContentBlockText(
      TextContent._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final TextContent value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'text';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'text',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentBlockText &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ContentBlockText(value: $value, extra: $extra)';
}

/// Images for visual context or analysis.
///
/// Requires the `image` prompt capability when included in prompts.
final class ContentBlockImage extends ContentBlock {
  const ContentBlockImage(this.value, {this.extra = const <String, Object?>{}});

  factory ContentBlockImage.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ContentBlockImage(
      ImageContent._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final ImageContent value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'image';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'image',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentBlockImage &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ContentBlockImage(value: $value, extra: $extra)';
}

/// Audio data for transcription or analysis.
///
/// Requires the `audio` prompt capability when included in prompts.
final class ContentBlockAudio extends ContentBlock {
  const ContentBlockAudio(this.value, {this.extra = const <String, Object?>{}});

  factory ContentBlockAudio.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ContentBlockAudio(
      AudioContent._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final AudioContent value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'audio';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'audio',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentBlockAudio &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ContentBlockAudio(value: $value, extra: $extra)';
}

/// References to resources that the receiver may be able to read.
///
/// All Agents MUST support resource links in prompts.
final class ContentBlockResourceLink extends ContentBlock {
  const ContentBlockResourceLink(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ContentBlockResourceLink.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ContentBlockResourceLink(
      ResourceLink._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final ResourceLink value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'resource_link';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'resource_link',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentBlockResourceLink &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ContentBlockResourceLink(value: $value, extra: $extra)';
}

/// Complete resource contents embedded directly in the message.
///
/// Preferred for including context as it avoids extra round-trips.
///
/// Requires the `embeddedContext` prompt capability when included in prompts.
final class ContentBlockResource extends ContentBlock {
  const ContentBlockResource(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ContentBlockResource.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ContentBlockResource(
      EmbeddedResource._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final EmbeddedResource value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'resource';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'resource',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentBlockResource &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ContentBlockResource(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [ContentBlock] variants.
final class ContentBlockUnknown extends ContentBlock {
  const ContentBlockUnknown({this.discriminator, required this.rawJson});

  factory ContentBlockUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return ContentBlockUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentBlockUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'ContentBlockUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// A streamed item of message content.
final class ContentChunk {
  const ContentChunk({
    required this.messageId,
    required this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ContentChunk.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ContentChunk _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ContentChunk(
    messageId: AcpJson.readRequired<MessageId>(
      map,
      'messageId',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readRequired<ContentBlock>(
      map,
      'content',
      ContentBlock.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'messageId',
    'content',
    '_meta',
  };

  /// A unique identifier for the message this chunk belongs to.
  ///
  /// All chunks belonging to the same message share the same `messageId`.
  /// Chunks for different messages can interleave.
  final MessageId messageId;

  /// A single item of content
  final ContentBlock content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  /// This metadata is scoped to the chunk and does not patch stored metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'messageId': messageId,
    'content': content.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ContentChunk copyWith({
    MessageId? messageId,
    ContentBlock? content,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ContentChunk(
    messageId: messageId ?? this.messageId,
    content: content ?? this.content,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentChunk &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ContentChunk(messageId: $messageId, content: $content, meta: $meta)';
}

/// Cost information for a session.
final class Cost {
  const Cost({
    required this.amount,
    required this.currency,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Cost.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Cost _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Cost(
    amount: AcpJson.readRequired<double>(
      map,
      'amount',
      AcpJson.expectDouble,
      parentPath: path,
    ),
    currency: AcpJson.readRequired<String>(
      map,
      'currency',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'amount', 'currency', '_meta'};

  /// Total cumulative cost for session.
  final double amount;

  /// Unit of `amount`: an ISO 4217 currency code (e.g., "USD", "EUR") for money, or another
  /// unit such as "credits".
  final String currency;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'amount': amount,
    'currency': currency,
    if (meta != null) '_meta': meta!,
  };

  Cost copyWith({
    double? amount,
    String? currency,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Cost(
    amount: amount ?? this.amount,
    currency: currency ?? this.currency,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cost &&
          AcpJson.deepEquals(other.amount, amount) &&
          AcpJson.deepEquals(other.currency, currency) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(amount),
    AcpJson.deepHash(currency),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'Cost(amount: $amount, currency: $currency, meta: $meta)';
}

/// Request from the Agent to elicit structured user input.
///
/// The Agent sends this to the Client to request information from the user,
/// either via a form or by directing them to a URL.
/// Elicitations are tied to a session (optionally a tool call) or a request.
///
/// A session-scoped request follows the aggregate foreground-state contract:
/// Agents SHOULD report `requires_action` when the whole foreground workflow is
/// blocked on user action. Once reported, they MUST report `running` when progress
/// resumes, or `idle` if work ends without resuming. Independent background requests
/// and request-scoped elicitations do not themselves change session state.
/// Accepting a URL does not mean the external interaction completed.
///
/// When an Agent stops waiting for an elicitation because its work was cancelled,
/// it MUST cancel the request with `$/cancel_request`.
/// The request's scope alone does not establish that dependency.
///
/// See protocol docs: [Elicitation](https://agentclientprotocol.com/protocol/v2/elicitation)
sealed class CreateElicitationRequest {
  const CreateElicitationRequest();

  /// A plain-text message explaining to the user what the Agent needs and why.
  String get message;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  Map<String, Object?>? get meta;

  /// Discriminator wire value (`mode`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory CreateElicitationRequest.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['mode'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'form':
        return CreateElicitationRequestForm.fromJson(map, path);
      case 'url':
        return CreateElicitationRequestUrl.fromJson(map, path);
      default:
        return CreateElicitationRequestUnknown.fromJson(map, path);
    }
  }
}

/// Form-based elicitation where the Client renders a form from the provided schema.
final class CreateElicitationRequestForm extends CreateElicitationRequest {
  const CreateElicitationRequestForm({
    required this.message,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory CreateElicitationRequestForm.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final payloadMap = AcpJson.omitKeys(map, _delegatedOmitKeys);
    return CreateElicitationRequestForm(
      message: AcpJson.readRequired<String>(
        map,
        'message',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: ElicitationFormMode.fromJson(payloadMap, path),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'mode',
    'message',
    '_meta',
  };

  @override
  final String message;
  @override
  final Map<String, Object?>? meta;
  final ElicitationFormMode value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'form';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'message': message,
    if (meta != null) '_meta': meta!,
    'mode': 'form',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateElicitationRequestForm &&
          AcpJson.deepEquals(other.message, message) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(message),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CreateElicitationRequestForm(message: $message, meta: $meta, value: $value, extra: $extra)';
}

/// URL-based elicitation where the Client directs the user to a URL.
final class CreateElicitationRequestUrl extends CreateElicitationRequest {
  const CreateElicitationRequestUrl({
    required this.message,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory CreateElicitationRequestUrl.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final payloadMap = AcpJson.omitKeys(map, _delegatedOmitKeys);
    return CreateElicitationRequestUrl(
      message: AcpJson.readRequired<String>(
        map,
        'message',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: ElicitationUrlMode.fromJson(payloadMap, path),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'mode',
    'message',
    '_meta',
  };

  @override
  final String message;
  @override
  final Map<String, Object?>? meta;
  final ElicitationUrlMode value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'url';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'message': message,
    if (meta != null) '_meta': meta!,
    'mode': 'url',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateElicitationRequestUrl &&
          AcpJson.deepEquals(other.message, message) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(message),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CreateElicitationRequestUrl(message: $message, meta: $meta, value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [CreateElicitationRequest] variants.
final class CreateElicitationRequestUnknown extends CreateElicitationRequest {
  const CreateElicitationRequestUnknown({
    required this.message,
    this.meta,
    this.discriminator,
    required this.rawJson,
  });

  factory CreateElicitationRequestUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['mode'];
    return CreateElicitationRequestUnknown(
      message: AcpJson.readRequired<String>(
        map,
        'message',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String message;
  @override
  final Map<String, Object?>? meta;
  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateElicitationRequestUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'CreateElicitationRequestUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Response from the Client to an elicitation request.
sealed class CreateElicitationResponse {
  const CreateElicitationResponse();

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  Map<String, Object?>? get meta;

  /// Discriminator wire value (`action`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory CreateElicitationResponse.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['action'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'accept':
        return CreateElicitationResponseAccept.fromJson(map, path);
      case 'decline':
        return CreateElicitationResponseDecline.fromJson(map, path);
      case 'cancel':
        return CreateElicitationResponseCancel.fromJson(map, path);
      default:
        return CreateElicitationResponseUnknown.fromJson(map, path);
    }
  }
}

/// The user accepted and provided content.
final class CreateElicitationResponseAccept extends CreateElicitationResponse {
  const CreateElicitationResponseAccept({
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory CreateElicitationResponseAccept.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return CreateElicitationResponseAccept(
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: ElicitationAcceptAction._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'action', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final ElicitationAcceptAction value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'accept';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    if (meta != null) '_meta': meta!,
    'action': 'accept',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateElicitationResponseAccept &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CreateElicitationResponseAccept(meta: $meta, value: $value, extra: $extra)';
}

/// The user declined the elicitation.
final class CreateElicitationResponseDecline extends CreateElicitationResponse {
  const CreateElicitationResponseDecline({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CreateElicitationResponseDecline.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return CreateElicitationResponseDecline(
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{'action', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'decline';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
    'action': 'decline',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateElicitationResponseDecline &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'CreateElicitationResponseDecline(meta: $meta, extra: $extra)';
}

/// The elicitation was cancelled.
final class CreateElicitationResponseCancel extends CreateElicitationResponse {
  const CreateElicitationResponseCancel({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CreateElicitationResponseCancel.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return CreateElicitationResponseCancel(
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{'action', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'cancel';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
    'action': 'cancel',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateElicitationResponseCancel &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'CreateElicitationResponseCancel(meta: $meta, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [CreateElicitationResponse] variants.
final class CreateElicitationResponseUnknown extends CreateElicitationResponse {
  const CreateElicitationResponseUnknown({
    this.meta,
    this.discriminator,
    required this.rawJson,
  });

  factory CreateElicitationResponseUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['action'];
    return CreateElicitationResponseUnknown(
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final Map<String, Object?>? meta;
  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateElicitationResponseUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'CreateElicitationResponseUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Request parameters for deleting an existing session from `session/list`.
///
/// Only available if the Agent supports the `session.delete` capability.
final class DeleteSessionRequest {
  const DeleteSessionRequest({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory DeleteSessionRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static DeleteSessionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => DeleteSessionRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'sessionId', '_meta'};

  /// The ID of the session to delete.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  DeleteSessionRequest copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => DeleteSessionRequest(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeleteSessionRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'DeleteSessionRequest(sessionId: $sessionId, meta: $meta)';
}

/// Response from deleting a session.
final class DeleteSessionResponse {
  const DeleteSessionResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory DeleteSessionResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static DeleteSessionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => DeleteSessionResponse(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  DeleteSessionResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => DeleteSessionResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeleteSessionResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'DeleteSessionResponse(meta: $meta)';
}

/// File changes produced by a tool call.
///
/// `changes` is authoritative for affected absolute paths and operations.
/// `patch` optionally carries renderable text for some or all of those changes
/// and MUST be consistent with `changes`. Agents SHOULD provide `patch` whenever
/// feasible. Clients MUST handle diffs where `patch` is omitted or `null`.
///
/// See protocol docs: [Content](https://agentclientprotocol.com/protocol/v2/tool-calls#content)
final class Diff {
  const Diff({
    required this.changes,
    this.patch,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Diff.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Diff _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Diff(
    changes: AcpJson.readRequired<List<DiffChange>>(
      map,
      'changes',
      (v, p) => AcpJson.expectList<DiffChange>(
        v,
        DiffChange.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
    ),
    patch: AcpJson.readOptional<DiffPatch>(
      map,
      'patch',
      DiffPatch.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'changes', 'patch', '_meta'};

  /// Structured file changes described by this diff. Agents MUST include at least one entry.
  ///
  /// Clients can use this field without parsing patch text to determine affected paths.
  final List<DiffChange> changes;

  /// Renderable patch text for some or all of the structured changes.
  ///
  /// Agents SHOULD provide patch text whenever feasible. Omitted and `null` are
  /// equivalent and mean no renderable patch text was provided.
  final DiffPatch? patch;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'changes': changes.map<Object?>((item) => item.toJson()).toList(),
    if (patch != null) 'patch': patch!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  Diff copyWith({
    List<DiffChange>? changes,
    Object? patch = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Diff(
    changes: changes ?? this.changes,
    patch: identical(patch, acpUnset) ? this.patch : patch as DiffPatch?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Diff &&
          AcpJson.deepEquals(other.changes, changes) &&
          AcpJson.deepEquals(other.patch, patch) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(changes),
    AcpJson.deepHash(patch),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'Diff(changes: $changes, patch: $patch, meta: $meta)';
}

/// One file-level change described by a `Diff`.
///
/// Structured change metadata lets Clients identify affected files and
/// operations without parsing the text patch.
sealed class DiffChange {
  const DiffChange();

  /// File content kind after the operation (for `delete`, of the deleted file).
  ///
  /// Omitted and `null` are equivalent and mean the content kind is unknown.
  DiffFileType? get fileType;

  /// MIME type of the file contents after the operation (for `delete`, of the deleted file).
  ///
  /// Omitted and `null` are equivalent and mean the MIME type is unknown.
  MediaType? get mimeType;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  Map<String, Object?>? get meta;

  /// Discriminator wire value (`operation`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory DiffChange.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['operation'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'add':
        return DiffChangeAdd.fromJson(map, path);
      case 'delete':
        return DiffChangeDelete.fromJson(map, path);
      case 'modify':
        return DiffChangeModify.fromJson(map, path);
      case 'move':
        return DiffChangeMove.fromJson(map, path);
      case 'copy':
        return DiffChangeCopy.fromJson(map, path);
      default:
        return DiffChangeUnknown.fromJson(map, path);
    }
  }
}

/// A file was added.
final class DiffChangeAdd extends DiffChange {
  const DiffChangeAdd({
    this.fileType,
    this.mimeType,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory DiffChangeAdd.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return DiffChangeAdd(
      fileType: AcpJson.readOptional<DiffFileType>(
        map,
        'fileType',
        DiffFileType.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      mimeType: AcpJson.readOptional<MediaType>(
        map,
        'mimeType',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: DiffPathChange._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'operation',
    'fileType',
    'mimeType',
    '_meta',
  };

  @override
  final DiffFileType? fileType;
  @override
  final MediaType? mimeType;
  @override
  final Map<String, Object?>? meta;
  final DiffPathChange value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'add';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    if (fileType != null) 'fileType': fileType!.toJson(),
    if (mimeType != null) 'mimeType': mimeType!,
    if (meta != null) '_meta': meta!,
    'operation': 'add',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffChangeAdd &&
          AcpJson.deepEquals(other.fileType, fileType) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(fileType),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'DiffChangeAdd(fileType: $fileType, mimeType: $mimeType, meta: $meta, value: $value, extra: $extra)';
}

/// A file was deleted.
final class DiffChangeDelete extends DiffChange {
  const DiffChangeDelete({
    this.fileType,
    this.mimeType,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory DiffChangeDelete.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return DiffChangeDelete(
      fileType: AcpJson.readOptional<DiffFileType>(
        map,
        'fileType',
        DiffFileType.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      mimeType: AcpJson.readOptional<MediaType>(
        map,
        'mimeType',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: DiffPathChange._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'operation',
    'fileType',
    'mimeType',
    '_meta',
  };

  @override
  final DiffFileType? fileType;
  @override
  final MediaType? mimeType;
  @override
  final Map<String, Object?>? meta;
  final DiffPathChange value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'delete';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    if (fileType != null) 'fileType': fileType!.toJson(),
    if (mimeType != null) 'mimeType': mimeType!,
    if (meta != null) '_meta': meta!,
    'operation': 'delete',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffChangeDelete &&
          AcpJson.deepEquals(other.fileType, fileType) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(fileType),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'DiffChangeDelete(fileType: $fileType, mimeType: $mimeType, meta: $meta, value: $value, extra: $extra)';
}

/// A file was modified in place.
final class DiffChangeModify extends DiffChange {
  const DiffChangeModify({
    this.fileType,
    this.mimeType,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory DiffChangeModify.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return DiffChangeModify(
      fileType: AcpJson.readOptional<DiffFileType>(
        map,
        'fileType',
        DiffFileType.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      mimeType: AcpJson.readOptional<MediaType>(
        map,
        'mimeType',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: DiffPathChange._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'operation',
    'fileType',
    'mimeType',
    '_meta',
  };

  @override
  final DiffFileType? fileType;
  @override
  final MediaType? mimeType;
  @override
  final Map<String, Object?>? meta;
  final DiffPathChange value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'modify';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    if (fileType != null) 'fileType': fileType!.toJson(),
    if (mimeType != null) 'mimeType': mimeType!,
    if (meta != null) '_meta': meta!,
    'operation': 'modify',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffChangeModify &&
          AcpJson.deepEquals(other.fileType, fileType) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(fileType),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'DiffChangeModify(fileType: $fileType, mimeType: $mimeType, meta: $meta, value: $value, extra: $extra)';
}

/// A file was moved or renamed.
final class DiffChangeMove extends DiffChange {
  const DiffChangeMove({
    this.fileType,
    this.mimeType,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory DiffChangeMove.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return DiffChangeMove(
      fileType: AcpJson.readOptional<DiffFileType>(
        map,
        'fileType',
        DiffFileType.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      mimeType: AcpJson.readOptional<MediaType>(
        map,
        'mimeType',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: DiffPathPairChange._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'operation',
    'fileType',
    'mimeType',
    '_meta',
  };

  @override
  final DiffFileType? fileType;
  @override
  final MediaType? mimeType;
  @override
  final Map<String, Object?>? meta;
  final DiffPathPairChange value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'move';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    if (fileType != null) 'fileType': fileType!.toJson(),
    if (mimeType != null) 'mimeType': mimeType!,
    if (meta != null) '_meta': meta!,
    'operation': 'move',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffChangeMove &&
          AcpJson.deepEquals(other.fileType, fileType) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(fileType),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'DiffChangeMove(fileType: $fileType, mimeType: $mimeType, meta: $meta, value: $value, extra: $extra)';
}

/// A file was copied.
final class DiffChangeCopy extends DiffChange {
  const DiffChangeCopy({
    this.fileType,
    this.mimeType,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory DiffChangeCopy.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return DiffChangeCopy(
      fileType: AcpJson.readOptional<DiffFileType>(
        map,
        'fileType',
        DiffFileType.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      mimeType: AcpJson.readOptional<MediaType>(
        map,
        'mimeType',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: DiffPathPairChange._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'operation',
    'fileType',
    'mimeType',
    '_meta',
  };

  @override
  final DiffFileType? fileType;
  @override
  final MediaType? mimeType;
  @override
  final Map<String, Object?>? meta;
  final DiffPathPairChange value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'copy';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    if (fileType != null) 'fileType': fileType!.toJson(),
    if (mimeType != null) 'mimeType': mimeType!,
    if (meta != null) '_meta': meta!,
    'operation': 'copy',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffChangeCopy &&
          AcpJson.deepEquals(other.fileType, fileType) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(fileType),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'DiffChangeCopy(fileType: $fileType, mimeType: $mimeType, meta: $meta, value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [DiffChange] variants.
final class DiffChangeUnknown extends DiffChange {
  const DiffChangeUnknown({
    this.fileType,
    this.mimeType,
    this.meta,
    this.discriminator,
    required this.rawJson,
  });

  factory DiffChangeUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['operation'];
    return DiffChangeUnknown(
      fileType: AcpJson.readOptional<DiffFileType>(
        map,
        'fileType',
        DiffFileType.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      mimeType: AcpJson.readOptional<MediaType>(
        map,
        'mimeType',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final DiffFileType? fileType;
  @override
  final MediaType? mimeType;
  @override
  final Map<String, Object?>? meta;
  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffChangeUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'DiffChangeUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Kind of file content represented by a diff change.
extension type const DiffFileType(String value) {
  factory DiffFileType.fromJson(Object? json, [String path = r'$']) =>
      DiffFileType(AcpJson.expectString(json, path));

  /// Text content.
  static const DiffFileType text = DiffFileType('text');

  /// Binary or otherwise non-text content.
  static const DiffFileType binary = DiffFileType('binary');

  /// Directory entry.
  static const DiffFileType directory = DiffFileType('directory');

  /// Symbolic link.
  static const DiffFileType symlink = DiffFileType('symlink');

  /// All specification-defined values for [DiffFileType].
  static const List<DiffFileType> values = <DiffFileType>[
    text,
    binary,
    directory,
    symlink,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Renderable patch text and its format.
final class DiffPatch {
  const DiffPatch({
    required this.format,
    required this.text,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory DiffPatch.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static DiffPatch _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => DiffPatch(
    format: AcpJson.readRequired<DiffPatchFormat>(
      map,
      'format',
      DiffPatchFormat.fromJson,
      parentPath: path,
    ),
    text: AcpJson.readRequired<String>(
      map,
      'text',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'format', 'text', '_meta'};

  /// Patch format. The only ACP-defined value is `git_patch`.
  final DiffPatchFormat format;

  /// Patch text in the format named by `format`.
  final String text;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'format': format.toJson(),
    'text': text,
    if (meta != null) '_meta': meta!,
  };

  DiffPatch copyWith({
    DiffPatchFormat? format,
    String? text,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => DiffPatch(
    format: format ?? this.format,
    text: text ?? this.text,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffPatch &&
          AcpJson.deepEquals(other.format, format) &&
          AcpJson.deepEquals(other.text, text) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(format),
    AcpJson.deepHash(text),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'DiffPatch(format: $format, text: $text, meta: $meta)';
}

/// Text patch format used by `DiffPatch`.
extension type const DiffPatchFormat(String value) {
  factory DiffPatchFormat.fromJson(Object? json, [String path = r'$']) =>
      DiffPatchFormat(AcpJson.expectString(json, path));

  /// One or more `diff --git` sections in Git's `--patch` (`-p`) text format.
  ///
  /// Unlike Git, which writes paths relative to the repository root, every
  /// path MUST be absolute, including in `rename from`, `rename to`,
  /// `copy from`, and `copy to` lines, and MUST NOT have a prefix such as
  /// Git's default `a/` and `b/`. Otherwise paths follow Git: `/dev/null`
  /// names the missing side of an added or deleted file in the `---` and
  /// `+++` lines, and paths with unusual characters are quoted as Git quotes
  /// them. Each path, once unquoted, is the same native absolute path string as
  /// the matching `changes` entry. Surrounding commit metadata and email envelopes MUST NOT be
  /// included.
  static const DiffPatchFormat gitPatch = DiffPatchFormat('git_patch');

  /// All specification-defined values for [DiffPatchFormat].
  static const List<DiffPatchFormat> values = <DiffPatchFormat>[gitPatch];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Operation metadata for add, delete, and modify changes.
final class DiffPathChange {
  const DiffPathChange({
    required this.path,
    this.extra = const <String, Object?>{},
  });

  factory DiffPathChange.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static DiffPathChange _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => DiffPathChange(
    path: AcpJson.readRequired<AbsolutePath>(
      map,
      'path',
      AcpJson.expectString,
      parentPath: path,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'path'};

  /// Absolute path for the operation.
  final AbsolutePath path;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'path': path,
  };

  DiffPathChange copyWith({AbsolutePath? path, Map<String, Object?>? extra}) =>
      DiffPathChange(path: path ?? this.path, extra: extra ?? this.extra);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffPathChange &&
          AcpJson.deepEquals(other.path, path) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(path), AcpJson.deepHash(extra));

  @override
  String toString() => 'DiffPathChange(path: $path)';
}

/// Operation metadata for move and copy changes.
final class DiffPathPairChange {
  const DiffPathPairChange({
    required this.oldPath,
    required this.path,
    this.extra = const <String, Object?>{},
  });

  factory DiffPathPairChange.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static DiffPathPairChange _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => DiffPathPairChange(
    oldPath: AcpJson.readRequired<AbsolutePath>(
      map,
      'oldPath',
      AcpJson.expectString,
      parentPath: path,
    ),
    path: AcpJson.readRequired<AbsolutePath>(
      map,
      'path',
      AcpJson.expectString,
      parentPath: path,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'oldPath', 'path'};

  /// Absolute path before the operation.
  final AbsolutePath oldPath;

  /// Absolute path after the operation.
  final AbsolutePath path;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'oldPath': oldPath,
    'path': path,
  };

  DiffPathPairChange copyWith({
    AbsolutePath? oldPath,
    AbsolutePath? path,
    Map<String, Object?>? extra,
  }) => DiffPathPairChange(
    oldPath: oldPath ?? this.oldPath,
    path: path ?? this.path,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiffPathPairChange &&
          AcpJson.deepEquals(other.oldPath, oldPath) &&
          AcpJson.deepEquals(other.path, path) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(oldPath),
    AcpJson.deepHash(path),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'DiffPathPairChange(oldPath: $oldPath, path: $path)';
}

/// The user accepted the elicitation and provided content.
final class ElicitationAcceptAction {
  const ElicitationAcceptAction({
    this.content,
    this.extra = const <String, Object?>{},
  });

  factory ElicitationAcceptAction.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ElicitationAcceptAction _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ElicitationAcceptAction(
    content: AcpJson.readOptional<Map<String, ElicitationContentValue>>(
      map,
      'content',
      (v, p) => AcpJson.expectMapOf<ElicitationContentValue>(
        v,
        ElicitationContentValue.fromJson,
        path: p,
      ),
      parentPath: path,
      defaultOnError: false,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'content'};

  /// The user-provided content, if any, as an object matching the requested schema.
  ///
  /// Omitted and `null` are equivalent and mean no content is provided.
  final Map<String, ElicitationContentValue>? content;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (content != null)
      'content': content!.map<String, Object?>(
        (k, val) => MapEntry<String, Object?>(k, val.toJson()),
      ),
  };

  ElicitationAcceptAction copyWith({
    Object? content = acpUnset,
    Map<String, Object?>? extra,
  }) => ElicitationAcceptAction(
    content: identical(content, acpUnset)
        ? this.content
        : content as Map<String, ElicitationContentValue>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationAcceptAction &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(content), AcpJson.deepHash(extra));

  @override
  String toString() => 'ElicitationAcceptAction(content: $content)';
}

/// Elicitation capabilities supported by the Client.
final class ElicitationCapabilities {
  const ElicitationCapabilities({
    this.form,
    this.url,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ElicitationCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ElicitationCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ElicitationCapabilities(
    form: AcpJson.readOptional<ElicitationFormCapabilities>(
      map,
      'form',
      ElicitationFormCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    url: AcpJson.readOptional<ElicitationUrlCapabilities>(
      map,
      'url',
      ElicitationUrlCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'form', 'url', '_meta'};

  /// Whether the Client supports form-based elicitation.
  ///
  /// Optional. Omitted and `null` are equivalent and mean form support is not advertised.
  /// Supplying `{}` explicitly advertises form support.
  final ElicitationFormCapabilities? form;

  /// Whether the Client supports URL-based elicitation.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Client does not advertise support.
  /// Supplying `{}` means the Client supports URL-based elicitation.
  final ElicitationUrlCapabilities? url;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (form != null) 'form': form!.toJson(),
    if (url != null) 'url': url!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ElicitationCapabilities copyWith({
    Object? form = acpUnset,
    Object? url = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ElicitationCapabilities(
    form: identical(form, acpUnset)
        ? this.form
        : form as ElicitationFormCapabilities?,
    url: identical(url, acpUnset)
        ? this.url
        : url as ElicitationUrlCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationCapabilities &&
          AcpJson.deepEquals(other.form, form) &&
          AcpJson.deepEquals(other.url, url) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(form),
    AcpJson.deepHash(url),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ElicitationCapabilities(form: $form, url: $url, meta: $meta)';
}

/// Allowed wire representations for `ElicitationContentValue`.
sealed class ElicitationContentValue {
  const ElicitationContentValue();

  Object? toJson();

  factory ElicitationContentValue.fromJson(Object? json, [String path = r'$']) {
    if (json is bool) {
      return ElicitationContentValueBool(json);
    }
    if (json is int) {
      return ElicitationContentValueInt(json);
    }
    if (json is double && json.isFinite && json == json.truncateToDouble()) {
      return ElicitationContentValueInt(json.toInt());
    }
    if (json is num && json.isFinite) {
      return ElicitationContentValueNumber(json.toDouble());
    }
    if (json is String) {
      return ElicitationContentValueString(json);
    }
    if (json is List) {
      try {
        return ElicitationContentValueStringArray.fromJson(json, path);
      } on AcpFormatException {
        // Try next list variant.
      }
    }
    return ElicitationContentValueOther(json);
  }
}

/// String value accepted in elicitation response content.
final class ElicitationContentValueString extends ElicitationContentValue {
  const ElicitationContentValueString(this.value);

  final String value;

  @override
  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationContentValueString &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'ElicitationContentValueString($value)';
}

/// Integer value accepted in elicitation response content.
final class ElicitationContentValueInt extends ElicitationContentValue {
  const ElicitationContentValueInt(this.value);

  final int value;

  @override
  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationContentValueInt &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'ElicitationContentValueInt($value)';
}

/// Number value accepted in elicitation response content.
final class ElicitationContentValueNumber extends ElicitationContentValue {
  const ElicitationContentValueNumber(this.value);

  final double value;

  @override
  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationContentValueNumber &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'ElicitationContentValueNumber($value)';
}

/// Boolean value accepted in elicitation response content.
final class ElicitationContentValueBool extends ElicitationContentValue {
  const ElicitationContentValueBool(this.value);

  final bool value;

  @override
  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationContentValueBool &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'ElicitationContentValueBool($value)';
}

/// String array value accepted in elicitation response content.
final class ElicitationContentValueStringArray extends ElicitationContentValue {
  const ElicitationContentValueStringArray(this.value);

  factory ElicitationContentValueStringArray.fromJson(
    Object? json, [
    String path = r'$',
  ]) => ElicitationContentValueStringArray(
    AcpJson.expectList<String>(
      json,
      (item, p) => AcpJson.expectString(item, p),
      path: path,
    ),
  );

  final List<String> value;

  @override
  List<Object?> toJson() => value.map<Object?>((item) => item).toList();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationContentValueStringArray &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'ElicitationContentValueStringArray($value)';
}

/// Any other JSON value, such as the value of a custom or future property type.
///
/// Preserved as sent. Agents validate it against the requested schema like any
/// other value.
final class ElicitationContentValueOther extends ElicitationContentValue {
  const ElicitationContentValueOther(this.value);

  final Object? value;

  @override
  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationContentValueOther &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'ElicitationContentValueOther($value)';
}

/// Form-based elicitation capabilities.
///
/// Supplying `{}` means the Client supports form-based elicitation.
final class ElicitationFormCapabilities {
  const ElicitationFormCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ElicitationFormCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ElicitationFormCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ElicitationFormCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ElicitationFormCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ElicitationFormCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationFormCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ElicitationFormCapabilities(meta: $meta)';
}

/// Form-based elicitation mode where the Client renders a form from the provided schema.
sealed class ElicitationFormMode {
  const ElicitationFormMode();

  /// A JSON Schema describing the form fields to present to the user.
  ElicitationSchema get requestedSchema;

  Map<String, Object?> toJson();

  factory ElicitationFormMode.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    if (map.containsKey('sessionId')) {
      try {
        return ElicitationFormModeSession.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    if (map.containsKey('requestId')) {
      try {
        return ElicitationFormModeRequest.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    return ElicitationFormModeUnknown.fromJson(map, path);
  }
}

/// Tied to a session, optionally to a specific tool call within that session.
final class ElicitationFormModeSession extends ElicitationFormMode {
  const ElicitationFormModeSession({
    required this.requestedSchema,
    required this.value,
  });

  factory ElicitationFormModeSession.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationFormModeSession(
      requestedSchema: AcpJson.readRequired<ElicitationSchema>(
        map,
        'requestedSchema',
        ElicitationSchema.fromJson,
        parentPath: path,
      ),
      value: ElicitationSessionScope._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'requestedSchema'};

  @override
  final ElicitationSchema requestedSchema;
  final ElicitationSessionScope value;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    ...value.toJson(),
    'requestedSchema': requestedSchema.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationFormModeSession &&
          AcpJson.deepEquals(other.requestedSchema, requestedSchema) &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[
    AcpJson.deepHash(requestedSchema),
    AcpJson.deepHash(value),
  ]);

  @override
  String toString() => 'ElicitationFormModeSession(value: $value)';
}

/// Tied to a specific JSON-RPC request outside of a session
/// (e.g., during auth/configuration phases before any session is started).
final class ElicitationFormModeRequest extends ElicitationFormMode {
  const ElicitationFormModeRequest({
    required this.requestedSchema,
    required this.value,
  });

  factory ElicitationFormModeRequest.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationFormModeRequest(
      requestedSchema: AcpJson.readRequired<ElicitationSchema>(
        map,
        'requestedSchema',
        ElicitationSchema.fromJson,
        parentPath: path,
      ),
      value: ElicitationRequestScope._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'requestedSchema'};

  @override
  final ElicitationSchema requestedSchema;
  final ElicitationRequestScope value;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    ...value.toJson(),
    'requestedSchema': requestedSchema.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationFormModeRequest &&
          AcpJson.deepEquals(other.requestedSchema, requestedSchema) &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[
    AcpJson.deepHash(requestedSchema),
    AcpJson.deepHash(value),
  ]);

  @override
  String toString() => 'ElicitationFormModeRequest(value: $value)';
}

/// Forward-compatible fallback for unrecognized [ElicitationFormMode] values.
final class ElicitationFormModeUnknown extends ElicitationFormMode {
  const ElicitationFormModeUnknown({
    required this.requestedSchema,
    required this.rawJson,
  });

  factory ElicitationFormModeUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationFormModeUnknown(
      requestedSchema: AcpJson.readRequired<ElicitationSchema>(
        map,
        'requestedSchema',
        ElicitationSchema.fromJson,
        parentPath: path,
      ),
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final ElicitationSchema requestedSchema;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationFormModeUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'ElicitationFormModeUnknown($rawJson)';
}

/// Unique identifier for an elicitation.
typedef ElicitationId = String;

/// Property schema for elicitation form fields.
///
/// Each variant corresponds to a JSON Schema `"type"` value.
/// Single-select enums use `type: "string"` with `enum` or `oneOf` set.
/// Multi-select enums use `type: "array"`.
sealed class ElicitationPropertySchema {
  const ElicitationPropertySchema();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory ElicitationPropertySchema.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'string':
        return ElicitationPropertySchemaString.fromJson(map, path);
      case 'number':
        return ElicitationPropertySchemaNumber.fromJson(map, path);
      case 'integer':
        return ElicitationPropertySchemaInteger.fromJson(map, path);
      case 'boolean':
        return ElicitationPropertySchemaBoolean.fromJson(map, path);
      case 'array':
        return ElicitationPropertySchemaArray.fromJson(map, path);
      default:
        return ElicitationPropertySchemaUnknown.fromJson(map, path);
    }
  }
}

/// String property (or single-select enum when `enum`/`oneOf` is set).
final class ElicitationPropertySchemaString extends ElicitationPropertySchema {
  const ElicitationPropertySchemaString(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ElicitationPropertySchemaString.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationPropertySchemaString(
      StringPropertySchema._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final StringPropertySchema value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'string';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'string',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationPropertySchemaString &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'ElicitationPropertySchemaString(value: $value, extra: $extra)';
}

/// Number (floating-point) property.
final class ElicitationPropertySchemaNumber extends ElicitationPropertySchema {
  const ElicitationPropertySchemaNumber(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ElicitationPropertySchemaNumber.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationPropertySchemaNumber(
      NumberPropertySchema._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final NumberPropertySchema value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'number';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'number',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationPropertySchemaNumber &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'ElicitationPropertySchemaNumber(value: $value, extra: $extra)';
}

/// Integer property.
final class ElicitationPropertySchemaInteger extends ElicitationPropertySchema {
  const ElicitationPropertySchemaInteger(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ElicitationPropertySchemaInteger.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationPropertySchemaInteger(
      IntegerPropertySchema._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final IntegerPropertySchema value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'integer';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'integer',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationPropertySchemaInteger &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'ElicitationPropertySchemaInteger(value: $value, extra: $extra)';
}

/// Boolean property.
final class ElicitationPropertySchemaBoolean extends ElicitationPropertySchema {
  const ElicitationPropertySchemaBoolean(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ElicitationPropertySchemaBoolean.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationPropertySchemaBoolean(
      BooleanPropertySchema._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final BooleanPropertySchema value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'boolean';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'boolean',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationPropertySchemaBoolean &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'ElicitationPropertySchemaBoolean(value: $value, extra: $extra)';
}

/// Multi-select array property.
final class ElicitationPropertySchemaArray extends ElicitationPropertySchema {
  const ElicitationPropertySchemaArray(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ElicitationPropertySchemaArray.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationPropertySchemaArray(
      MultiSelectPropertySchema._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final MultiSelectPropertySchema value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'array';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'array',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationPropertySchemaArray &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'ElicitationPropertySchemaArray(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [ElicitationPropertySchema] variants.
final class ElicitationPropertySchemaUnknown extends ElicitationPropertySchema {
  const ElicitationPropertySchemaUnknown({
    this.discriminator,
    required this.rawJson,
  });

  factory ElicitationPropertySchemaUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return ElicitationPropertySchemaUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationPropertySchemaUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'ElicitationPropertySchemaUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Request-scoped elicitation, tied to a specific JSON-RPC request outside of a session
/// (e.g., during auth/configuration phases before any session is started).
final class ElicitationRequestScope {
  const ElicitationRequestScope({
    required this.requestId,
    this.extra = const <String, Object?>{},
  });

  factory ElicitationRequestScope.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ElicitationRequestScope _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ElicitationRequestScope(
    requestId: AcpJson.readRequired<RequestId>(
      map,
      'requestId',
      RequestId.fromJson,
      parentPath: path,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'requestId'};

  /// The pending Client-to-Agent request this elicitation is tied to.
  final RequestId requestId;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'requestId': requestId.toJson(),
  };

  ElicitationRequestScope copyWith({
    RequestId? requestId,
    Map<String, Object?>? extra,
  }) => ElicitationRequestScope(
    requestId: requestId ?? this.requestId,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationRequestScope &&
          AcpJson.deepEquals(other.requestId, requestId) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(requestId), AcpJson.deepHash(extra));

  @override
  String toString() => 'ElicitationRequestScope(requestId: $requestId)';
}

/// Type-safe elicitation schema for requesting structured user input.
///
/// This represents a JSON Schema object with primitive-typed properties,
/// as required by the elicitation specification.
final class ElicitationSchema {
  const ElicitationSchema({
    required this.typeField,
    this.title,
    required this.properties,
    this.requiredField,
    this.description,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ElicitationSchema.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ElicitationSchema _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ElicitationSchema(
    typeField: AcpJson.readRequired<ElicitationSchemaType>(
      map,
      'type',
      ElicitationSchemaType.fromJson,
      parentPath: path,
    ),
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    properties: AcpJson.readRequired<Map<String, ElicitationPropertySchema>>(
      map,
      'properties',
      (v, p) => AcpJson.expectMapOf<ElicitationPropertySchema>(
        v,
        ElicitationPropertySchema.fromJson,
        path: p,
      ),
      parentPath: path,
    ),
    requiredField: AcpJson.readOptional<List<String>>(
      map,
      'required',
      AcpJson.expectStringList,
      parentPath: path,
      defaultOnError: false,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'type',
    'title',
    'properties',
    'required',
    'description',
    '_meta',
  };

  /// Type discriminator. Always `"object"`. Any other value is rejected.
  final ElicitationSchemaType typeField;

  /// Optional plain-text title for the form as a whole.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Property definitions (MUST be primitive types).
  final Map<String, ElicitationPropertySchema> properties;

  /// List of required property names.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no property names are required.
  final List<String>? requiredField;

  /// Optional plain-text description of what the form asks the user to provide.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no schema description is provided.
  final String? description;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'type': typeField.toJson(),
    if (title != null) 'title': title!,
    'properties': properties.map<String, Object?>(
      (k, val) => MapEntry<String, Object?>(k, val.toJson()),
    ),
    if (requiredField != null) 'required': requiredField!,
    if (description != null) 'description': description!,
    if (meta != null) '_meta': meta!,
  };

  ElicitationSchema copyWith({
    ElicitationSchemaType? typeField,
    Object? title = acpUnset,
    Map<String, ElicitationPropertySchema>? properties,
    Object? requiredField = acpUnset,
    Object? description = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ElicitationSchema(
    typeField: typeField ?? this.typeField,
    title: identical(title, acpUnset) ? this.title : title as String?,
    properties: properties ?? this.properties,
    requiredField: identical(requiredField, acpUnset)
        ? this.requiredField
        : requiredField as List<String>?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationSchema &&
          AcpJson.deepEquals(other.typeField, typeField) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.properties, properties) &&
          AcpJson.deepEquals(other.requiredField, requiredField) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(typeField),
    AcpJson.deepHash(title),
    AcpJson.deepHash(properties),
    AcpJson.deepHash(requiredField),
    AcpJson.deepHash(description),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ElicitationSchema(typeField: $typeField, title: $title, properties: $properties, requiredField: $requiredField, description: $description, meta: $meta)';
}

/// Type discriminator for elicitation schemas.
extension type const ElicitationSchemaType(String value) {
  factory ElicitationSchemaType.fromJson(Object? json, [String path = r'$']) =>
      ElicitationSchemaType(AcpJson.expectString(json, path));

  /// Object schema type.
  static const ElicitationSchemaType object = ElicitationSchemaType('object');

  /// All specification-defined values for [ElicitationSchemaType].
  static const List<ElicitationSchemaType> values = <ElicitationSchemaType>[
    object,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Session-scoped elicitation, optionally tied to a specific tool call.
///
/// When `toolCallId` is set, the elicitation is tied to a specific tool call.
/// This is useful when an Agent receives an elicitation from an MCP server
/// during a tool call and needs to redirect it to the user.
final class ElicitationSessionScope {
  const ElicitationSessionScope({
    required this.sessionId,
    this.toolCallId,
    this.extra = const <String, Object?>{},
  });

  factory ElicitationSessionScope.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ElicitationSessionScope _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ElicitationSessionScope(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    toolCallId: AcpJson.readOptional<ToolCallId>(
      map,
      'toolCallId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'sessionId', 'toolCallId'};

  /// The session this elicitation is tied to.
  final SessionId sessionId;

  /// Optional tool call within the session.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the elicitation is scoped to the
  /// session without a specific tool call.
  final ToolCallId? toolCallId;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (toolCallId != null) 'toolCallId': toolCallId!,
  };

  ElicitationSessionScope copyWith({
    SessionId? sessionId,
    Object? toolCallId = acpUnset,
    Map<String, Object?>? extra,
  }) => ElicitationSessionScope(
    sessionId: sessionId ?? this.sessionId,
    toolCallId: identical(toolCallId, acpUnset)
        ? this.toolCallId
        : toolCallId as ToolCallId?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationSessionScope &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ElicitationSessionScope(sessionId: $sessionId, toolCallId: $toolCallId)';
}

/// URL-based elicitation capabilities.
///
/// Supplying `{}` means the Client supports URL-based elicitation.
final class ElicitationUrlCapabilities {
  const ElicitationUrlCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ElicitationUrlCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ElicitationUrlCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ElicitationUrlCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ElicitationUrlCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ElicitationUrlCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationUrlCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ElicitationUrlCapabilities(meta: $meta)';
}

/// URL-based elicitation mode where the Client directs the user to a URL.
sealed class ElicitationUrlMode {
  const ElicitationUrlMode();

  /// The unique identifier for this elicitation.
  ElicitationId get elicitationId;

  /// The URL to direct the user to.
  String get url;

  Map<String, Object?> toJson();

  factory ElicitationUrlMode.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    if (map.containsKey('sessionId')) {
      try {
        return ElicitationUrlModeSession.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    if (map.containsKey('requestId')) {
      try {
        return ElicitationUrlModeRequest.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    return ElicitationUrlModeUnknown.fromJson(map, path);
  }
}

/// Tied to a session, optionally to a specific tool call within that session.
final class ElicitationUrlModeSession extends ElicitationUrlMode {
  const ElicitationUrlModeSession({
    required this.elicitationId,
    required this.url,
    required this.value,
  });

  factory ElicitationUrlModeSession.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationUrlModeSession(
      elicitationId: AcpJson.readRequired<ElicitationId>(
        map,
        'elicitationId',
        AcpJson.expectString,
        parentPath: path,
      ),
      url: AcpJson.readRequired<String>(
        map,
        'url',
        AcpJson.expectString,
        parentPath: path,
      ),
      value: ElicitationSessionScope._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'elicitationId',
    'url',
  };

  @override
  final ElicitationId elicitationId;
  @override
  final String url;
  final ElicitationSessionScope value;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    ...value.toJson(),
    'elicitationId': elicitationId,
    'url': url,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationUrlModeSession &&
          AcpJson.deepEquals(other.elicitationId, elicitationId) &&
          AcpJson.deepEquals(other.url, url) &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[
    AcpJson.deepHash(elicitationId),
    AcpJson.deepHash(url),
    AcpJson.deepHash(value),
  ]);

  @override
  String toString() => 'ElicitationUrlModeSession(value: $value)';
}

/// Tied to a specific JSON-RPC request outside of a session
/// (e.g., during auth/configuration phases before any session is started).
final class ElicitationUrlModeRequest extends ElicitationUrlMode {
  const ElicitationUrlModeRequest({
    required this.elicitationId,
    required this.url,
    required this.value,
  });

  factory ElicitationUrlModeRequest.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationUrlModeRequest(
      elicitationId: AcpJson.readRequired<ElicitationId>(
        map,
        'elicitationId',
        AcpJson.expectString,
        parentPath: path,
      ),
      url: AcpJson.readRequired<String>(
        map,
        'url',
        AcpJson.expectString,
        parentPath: path,
      ),
      value: ElicitationRequestScope._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'elicitationId',
    'url',
  };

  @override
  final ElicitationId elicitationId;
  @override
  final String url;
  final ElicitationRequestScope value;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    ...value.toJson(),
    'elicitationId': elicitationId,
    'url': url,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationUrlModeRequest &&
          AcpJson.deepEquals(other.elicitationId, elicitationId) &&
          AcpJson.deepEquals(other.url, url) &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[
    AcpJson.deepHash(elicitationId),
    AcpJson.deepHash(url),
    AcpJson.deepHash(value),
  ]);

  @override
  String toString() => 'ElicitationUrlModeRequest(value: $value)';
}

/// Forward-compatible fallback for unrecognized [ElicitationUrlMode] values.
final class ElicitationUrlModeUnknown extends ElicitationUrlMode {
  const ElicitationUrlModeUnknown({
    required this.elicitationId,
    required this.url,
    required this.rawJson,
  });

  factory ElicitationUrlModeUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ElicitationUrlModeUnknown(
      elicitationId: AcpJson.readRequired<ElicitationId>(
        map,
        'elicitationId',
        AcpJson.expectString,
        parentPath: path,
      ),
      url: AcpJson.readRequired<String>(
        map,
        'url',
        AcpJson.expectString,
        parentPath: path,
      ),
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final ElicitationId elicitationId;
  @override
  final String url;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationUrlModeUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'ElicitationUrlModeUnknown($rawJson)';
}

/// The contents of a resource, embedded into a prompt or tool call result.
final class EmbeddedResource {
  const EmbeddedResource({
    required this.resource,
    this.annotations,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory EmbeddedResource.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static EmbeddedResource _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => EmbeddedResource(
    resource: AcpJson.readRequired<EmbeddedResourceResource>(
      map,
      'resource',
      EmbeddedResourceResource.fromJson,
      parentPath: path,
    ),
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'resource',
    'annotations',
    '_meta',
  };

  /// Embedded resource payload, either text or binary data.
  final EmbeddedResourceResource resource;

  /// Optional annotations that help Clients decide how to display or route this content.
  ///
  /// Omitted and `null` are equivalent and mean no annotations are provided.
  final Annotations? annotations;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'resource': resource.toJson(),
    if (annotations != null) 'annotations': annotations!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  EmbeddedResource copyWith({
    EmbeddedResourceResource? resource,
    Object? annotations = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => EmbeddedResource(
    resource: resource ?? this.resource,
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmbeddedResource &&
          AcpJson.deepEquals(other.resource, resource) &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(resource),
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'EmbeddedResource(resource: $resource, annotations: $annotations, meta: $meta)';
}

/// Resource content that can be embedded in a message.
sealed class EmbeddedResourceResource {
  const EmbeddedResourceResource();

  Map<String, Object?> toJson();

  factory EmbeddedResourceResource.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    if (map.containsKey('text') && map.containsKey('uri')) {
      try {
        return EmbeddedResourceResourceTextResourceContents.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    if (map.containsKey('blob') && map.containsKey('uri')) {
      try {
        return EmbeddedResourceResourceBlobResourceContents.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    return EmbeddedResourceResourceUnknown.fromJson(map, path);
  }
}

/// Text resource contents embedded directly in the message.
final class EmbeddedResourceResourceTextResourceContents
    extends EmbeddedResourceResource {
  const EmbeddedResourceResourceTextResourceContents(this.value);

  factory EmbeddedResourceResourceTextResourceContents.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return EmbeddedResourceResourceTextResourceContents(
      TextResourceContents._fromMap(map, path),
    );
  }

  final TextResourceContents value;

  @override
  Map<String, Object?> toJson() => <String, Object?>{...value.toJson()};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmbeddedResourceResourceTextResourceContents &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[AcpJson.deepHash(value)]);

  @override
  String toString() =>
      'EmbeddedResourceResourceTextResourceContents(value: $value)';
}

/// Binary resource contents embedded directly in the message.
final class EmbeddedResourceResourceBlobResourceContents
    extends EmbeddedResourceResource {
  const EmbeddedResourceResourceBlobResourceContents(this.value);

  factory EmbeddedResourceResourceBlobResourceContents.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return EmbeddedResourceResourceBlobResourceContents(
      BlobResourceContents._fromMap(map, path),
    );
  }

  final BlobResourceContents value;

  @override
  Map<String, Object?> toJson() => <String, Object?>{...value.toJson()};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmbeddedResourceResourceBlobResourceContents &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[AcpJson.deepHash(value)]);

  @override
  String toString() =>
      'EmbeddedResourceResourceBlobResourceContents(value: $value)';
}

/// Forward-compatible fallback for unrecognized [EmbeddedResourceResource] values.
final class EmbeddedResourceResourceUnknown extends EmbeddedResourceResource {
  const EmbeddedResourceResourceUnknown({required this.rawJson});

  factory EmbeddedResourceResourceUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return EmbeddedResourceResourceUnknown(
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmbeddedResourceResourceUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'EmbeddedResourceResourceUnknown($rawJson)';
}

/// A titled enum option with a const value, human-readable title, and optional description.
final class EnumOption {
  const EnumOption({
    required this.constField,
    required this.title,
    this.description,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory EnumOption.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static EnumOption _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => EnumOption(
    constField: AcpJson.readRequired<String>(
      map,
      'const',
      AcpJson.expectString,
      parentPath: path,
    ),
    title: AcpJson.readRequired<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'const',
    'title',
    'description',
    '_meta',
  };

  /// The constant value for this option.
  final String constField;

  /// Human-readable title for this choice, in plain text. `const` holds the corresponding value.
  final String title;

  /// Plain-text description to help the user choose between options.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'const': constField,
    'title': title,
    if (description != null) 'description': description!,
    if (meta != null) '_meta': meta!,
  };

  EnumOption copyWith({
    String? constField,
    String? title,
    Object? description = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => EnumOption(
    constField: constField ?? this.constField,
    title: title ?? this.title,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnumOption &&
          AcpJson.deepEquals(other.constField, constField) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(constField),
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'EnumOption(constField: $constField, title: $title, description: $description, meta: $meta)';
}

/// An environment variable to set when launching a process.
final class EnvVariable {
  const EnvVariable({
    required this.name,
    required this.value,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory EnvVariable.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static EnvVariable _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => EnvVariable(
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    value: AcpJson.readRequired<String>(
      map,
      'value',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'name', 'value', '_meta'};

  /// The name of the environment variable.
  final String name;

  /// The value to set for the environment variable.
  final String value;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'name': name,
    'value': value,
    if (meta != null) '_meta': meta!,
  };

  EnvVariable copyWith({
    String? name,
    String? value,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => EnvVariable(
    name: name ?? this.name,
    value: value ?? this.value,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnvVariable &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(name),
    AcpJson.deepHash(value),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'EnvVariable(name: $name, value: $value, meta: $meta)';
}

/// JSON-RPC error object.
///
/// Represents an error that occurred during method execution, following the
/// JSON-RPC 2.0 error object specification with optional additional data.
///
/// See protocol docs: [JSON-RPC Error Object](https://www.jsonrpc.org/specification#error_object)
final class Error {
  const Error({
    required this.code,
    required this.message,
    this.data,
    this.extra = const <String, Object?>{},
  });

  factory Error.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Error _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Error(
    code: AcpJson.readRequired<ErrorCode>(
      map,
      'code',
      ErrorCode.fromJson,
      parentPath: path,
    ),
    message: AcpJson.readRequired<String>(
      map,
      'message',
      AcpJson.expectString,
      parentPath: path,
    ),
    data: AcpJson.readOptional<ErrorData>(
      map,
      'data',
      ErrorData.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'code', 'message', 'data'};

  /// A number indicating the error type that occurred.
  /// This MUST be an integer as defined in the JSON-RPC specification.
  final ErrorCode code;

  /// A short, human-readable description of the error, in plain text.
  /// The sender SHOULD limit the message to a single concise sentence.
  final String message;

  /// Optional primitive or structured value that contains additional information about the error.
  /// This may include debugging information or context-specific details.
  ///
  /// Omitted and `null` are equivalent and mean no additional data is provided. Some codes
  /// define a shape: `UnsupportedProtocolVersionErrorData` for `-32022`, and
  /// `SessionNotFoundErrorData` for `-32002` when a session is not found.
  final ErrorData? data;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'code': code.toJson(),
    'message': message,
    if (data != null) 'data': data!.toJson(),
  };

  Error copyWith({
    ErrorCode? code,
    String? message,
    Object? data = acpUnset,
    Map<String, Object?>? extra,
  }) => Error(
    code: code ?? this.code,
    message: message ?? this.message,
    data: identical(data, acpUnset) ? this.data : data as ErrorData?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Error &&
          AcpJson.deepEquals(other.code, code) &&
          AcpJson.deepEquals(other.message, message) &&
          AcpJson.deepEquals(other.data, data) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(code),
    AcpJson.deepHash(message),
    AcpJson.deepHash(data),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'Error(code: $code, message: $message, data: $data)';
}

/// Predefined error codes for common JSON-RPC and ACP-specific errors.
///
/// Standard errors use the JSON-RPC 2.0 codes. ACP-specific errors use the JSON-RPC
/// server-error range (-32000 to -32099), and request cancellation uses -32800 from the
/// range LSP reserves (-32899 to -32800).
extension type const ErrorCode(int value) {
  factory ErrorCode.fromJson(Object? json, [String path = r'$']) =>
      ErrorCode(AcpJson.expectInt(json, path));

  /// **Parse error**: Invalid JSON was received by the server.
  /// An error occurred on the server while parsing the JSON text.
  static const ErrorCode parseError = ErrorCode(-32700);

  /// **Invalid request**: The JSON sent is not a valid Request object.
  static const ErrorCode invalidRequest = ErrorCode(-32600);

  /// **Method not found**: The method does not exist or is not available.
  static const ErrorCode methodNotFound = ErrorCode(-32601);

  /// **Invalid params**: The parameters are malformed or contain a value the receiver does not support.
  ///
  /// See protocol docs: [Invalid parameters](https://agentclientprotocol.com/protocol/v2/error#invalid-parameters)
  static const ErrorCode invalidParams = ErrorCode(-32602);

  /// **Internal error**: Internal JSON-RPC error.
  static const ErrorCode internalError = ErrorCode(-32603);

  /// **Request cancelled**: Execution of the method was aborted either due to a cancellation request from the caller or
  /// because of resource constraints or shutdown.
  static const ErrorCode requestCancelled = ErrorCode(-32800);

  /// **Authentication required**: Authentication is required before this operation can be performed.
  static const ErrorCode authenticationRequired = ErrorCode(-32000);

  /// **Resource not found**: A given resource, such as a session, was not found.
  static const ErrorCode resourceNotFound = ErrorCode(-32002);

  /// **Unsupported protocol version**: No protocol version supported by the Agent is at or below the requested version.
  /// The error data is an `UnsupportedProtocolVersionErrorData`.
  static const ErrorCode unsupportedProtocolVersion = ErrorCode(-32022);

  /// All specification-defined values for [ErrorCode].
  static const List<ErrorCode> values = <ErrorCode>[
    parseError,
    invalidRequest,
    methodNotFound,
    invalidParams,
    internalError,
    requestCancelled,
    authenticationRequired,
    resourceNotFound,
    unsupportedProtocolVersion,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  int toJson() => value;
}

/// Schema for the `data` field of an error: the shapes ACP defines, or any other value.
sealed class ErrorData {
  const ErrorData();

  Object? toJson();

  factory ErrorData.fromJson(Object? json, [String path = r'$']) {
    if (json is Map) {
      if (json.containsKey('requested') && json.containsKey('supported')) {
        try {
          return ErrorDataUnsupportedProtocolVersion.fromJson(json, path);
        } on AcpFormatException {
          // Try next variant.
        }
      }
    }
    if (json is Map) {
      if (json.containsKey('sessionId')) {
        try {
          return ErrorDataSessionNotFound.fromJson(json, path);
        } on AcpFormatException {
          // Try next variant.
        }
      }
    }
    return ErrorDataOther(json);
  }
}

final class ErrorDataUnsupportedProtocolVersion extends ErrorData {
  const ErrorDataUnsupportedProtocolVersion(this.value);

  factory ErrorDataUnsupportedProtocolVersion.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ErrorDataUnsupportedProtocolVersion(
      UnsupportedProtocolVersionErrorData._fromMap(map, path),
    );
  }

  final UnsupportedProtocolVersionErrorData value;

  @override
  Object? toJson() => <String, Object?>{...value.toJson()};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ErrorDataUnsupportedProtocolVersion &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[AcpJson.deepHash(value)]);

  @override
  String toString() => 'ErrorDataUnsupportedProtocolVersion(value: $value)';
}

final class ErrorDataSessionNotFound extends ErrorData {
  const ErrorDataSessionNotFound(this.value);

  factory ErrorDataSessionNotFound.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return ErrorDataSessionNotFound(
      SessionNotFoundErrorData._fromMap(map, path),
    );
  }

  final SessionNotFoundErrorData value;

  @override
  Object? toJson() => <String, Object?>{...value.toJson()};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ErrorDataSessionNotFound &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[AcpJson.deepHash(value)]);

  @override
  String toString() => 'ErrorDataSessionNotFound(value: $value)';
}

final class ErrorDataOther extends ErrorData {
  const ErrorDataOther(this.value);

  final Object? value;

  @override
  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ErrorDataOther && AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'ErrorDataOther($value)';
}

/// Details of a failure that ended active work.
final class ErrorStopReason {
  const ErrorStopReason({this.error, this.extra = const <String, Object?>{}});

  factory ErrorStopReason.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ErrorStopReason _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ErrorStopReason(
    error: AcpJson.readOptional<Error>(
      map,
      'error',
      Error.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'error'};

  /// The failure, as a JSON-RPC error object.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting failure details.
  /// Agents SHOULD include it.
  final Error? error;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (error != null) 'error': error!.toJson(),
  };

  ErrorStopReason copyWith({
    Object? error = acpUnset,
    Map<String, Object?>? extra,
  }) => ErrorStopReason(
    error: identical(error, acpUnset) ? this.error : error as Error?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ErrorStopReason &&
          AcpJson.deepEquals(other.error, error) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(error), AcpJson.deepHash(extra));

  @override
  String toString() => 'ErrorStopReason(error: $error)';
}

/// Allows either side to send an arbitrary notification that is not part of the ACP spec.
///
/// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
typedef ExtNotification = Object?;

/// Allows for sending an arbitrary request that is not part of the ACP spec.
///
/// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
typedef ExtRequest = Object?;

/// Allows for sending an arbitrary response to an extension request that is not part of the ACP spec.
///
/// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
typedef ExtResponse = Object?;

/// An HTTP header to set when making requests to the MCP server.
final class HttpHeader {
  const HttpHeader({
    required this.name,
    required this.value,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory HttpHeader.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static HttpHeader _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => HttpHeader(
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    value: AcpJson.readRequired<String>(
      map,
      'value',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'name', 'value', '_meta'};

  /// The name of the HTTP header.
  final String name;

  /// The value to set for the HTTP header.
  final String value;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'name': name,
    'value': value,
    if (meta != null) '_meta': meta!,
  };

  HttpHeader copyWith({
    String? name,
    String? value,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => HttpHeader(
    name: name ?? this.name,
    value: value ?? this.value,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HttpHeader &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(name),
    AcpJson.deepHash(value),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'HttpHeader(name: $name, value: $value, meta: $meta)';
}

/// An optionally-sized icon that can be displayed in a user interface.
final class Icon {
  const Icon({
    required this.src,
    this.mimeType,
    this.sizes,
    this.theme,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Icon.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Icon _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Icon(
    src: AcpJson.readRequired<String>(
      map,
      'src',
      AcpJson.expectString,
      parentPath: path,
    ),
    mimeType: AcpJson.readOptional<MediaType>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    sizes: AcpJson.readOptional<List<String>>(
      map,
      'sizes',
      (v, p) => AcpJson.expectStringList(v, p, true),
      parentPath: path,
      defaultOnError: true,
    ),
    theme: AcpJson.readOptional<IconTheme>(
      map,
      'theme',
      IconTheme.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'src',
    'mimeType',
    'sizes',
    'theme',
    '_meta',
  };

  /// A standard URI pointing to an icon resource. May be an HTTP/HTTPS URL or a
  /// `data:` URI with Base64-encoded image data.
  ///
  /// Clients MUST accept only `https:` and `data:` URIs, MUST fetch without
  /// credentials, and MUST NOT follow redirects that change the scheme or origin.
  final String src;

  /// Optional MIME type override if the source MIME type is missing or generic.
  ///
  /// Omitted and `null` are equivalent and mean the source MIME type is used.
  final MediaType? mimeType;

  /// Optional array of strings that specify sizes at which the icon can be used.
  /// Each string SHOULD be in `WxH` format (e.g., `"48x48"`, `"96x96"`) or
  /// `"any"` for scalable formats like SVG.
  ///
  /// If not provided, the Client SHOULD assume that the icon can be used at any size.
  ///
  /// Omitted and `null` are equivalent and mean no sizes are specified.
  final List<String>? sizes;

  /// Optional theme this icon is designed for.
  ///
  /// Omitted and `null` are equivalent and mean the icon is not theme-specific.
  final IconTheme? theme;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'src': src,
    if (mimeType != null) 'mimeType': mimeType!,
    if (sizes != null) 'sizes': sizes!,
    if (theme != null) 'theme': theme!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  Icon copyWith({
    String? src,
    Object? mimeType = acpUnset,
    Object? sizes = acpUnset,
    Object? theme = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Icon(
    src: src ?? this.src,
    mimeType: identical(mimeType, acpUnset)
        ? this.mimeType
        : mimeType as MediaType?,
    sizes: identical(sizes, acpUnset) ? this.sizes : sizes as List<String>?,
    theme: identical(theme, acpUnset) ? this.theme : theme as IconTheme?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Icon &&
          AcpJson.deepEquals(other.src, src) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.sizes, sizes) &&
          AcpJson.deepEquals(other.theme, theme) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(src),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(sizes),
    AcpJson.deepHash(theme),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'Icon(src: $src, mimeType: $mimeType, sizes: $sizes, theme: $theme, meta: $meta)';
}

/// Theme an icon is designed for.
extension type const IconTheme(String value) {
  factory IconTheme.fromJson(Object? json, [String path = r'$']) =>
      IconTheme(AcpJson.expectString(json, path));

  /// Icon designed for light backgrounds.
  static const IconTheme light = IconTheme('light');

  /// Icon designed for dark backgrounds.
  static const IconTheme dark = IconTheme('dark');

  /// All specification-defined values for [IconTheme].
  static const List<IconTheme> values = <IconTheme>[light, dark];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// A key the Client generates to identify one `session/prompt` submission across attempts.
///
/// The key is an opaque, case-sensitive string of 1 to 255 characters. It is scoped to the
/// session named by the request's `sessionId`.
///
/// See protocol docs: [Retrying a prompt](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#retrying-a-prompt)
typedef IdempotencyKey = String;

/// No foreground work is active. Background activity may continue.
///
/// Agents SHOULD include a `stopReason` when the idle transition ends foreground
/// work. An idle update that does not end foreground work need not include one.
/// Receivers treat an omitted or `null` `stopReason` as the Agent not reporting one.
/// Repeated or resume snapshots may carry the last stop reason for context.
/// They MUST NOT be counted as new completions or cancellations.
sealed class IdleStateUpdate {
  const IdleStateUpdate();

  /// Work running independently of foreground work, as a complete snapshot.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting
  /// background work, not that nothing is running. `[]` means no background work is
  /// running. An Agent that reports background work MUST include it on every state
  /// update for the session.
  ///
  /// See protocol docs: [Background Work](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#background-work)
  List<BackgroundWork>? get background;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  Map<String, Object?>? get meta;

  /// Discriminator wire value (`stopReason`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory IdleStateUpdate.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['stopReason'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'end_turn':
        return IdleStateUpdateEndTurn.fromJson(map, path);
      case 'max_tokens':
        return IdleStateUpdateMaxTokens.fromJson(map, path);
      case 'max_turn_requests':
        return IdleStateUpdateMaxTurnRequests.fromJson(map, path);
      case 'refusal':
        return IdleStateUpdateRefusal.fromJson(map, path);
      case 'cancelled':
        return IdleStateUpdateCancelled.fromJson(map, path);
      case 'error':
        return IdleStateUpdateError.fromJson(map, path);
      default:
        if (tag == null) {
          return IdleStateUpdateNone.fromJson(map, path);
        }
        return IdleStateUpdateUnknown.fromJson(map, path);
    }
  }
}

/// The active work ended successfully.
/// Includes locally handled commands that required no model call.
final class IdleStateUpdateEndTurn extends IdleStateUpdate {
  const IdleStateUpdateEndTurn({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateEndTurn.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateEndTurn(
      background: AcpJson.readOptional<List<BackgroundWork>>(
        map,
        'background',
        (v, p) => AcpJson.expectList<BackgroundWork>(
          v,
          BackgroundWork.fromJson,
          path: p,
        ),
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'stopReason',
    'background',
    '_meta',
  };

  @override
  final List<BackgroundWork>? background;
  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'end_turn';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
    'stopReason': 'end_turn',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateEndTurn &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'IdleStateUpdateEndTurn(background: $background, meta: $meta, extra: $extra)';
}

/// The active work ended because the Agent reached the maximum number of tokens.
final class IdleStateUpdateMaxTokens extends IdleStateUpdate {
  const IdleStateUpdateMaxTokens({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateMaxTokens.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateMaxTokens(
      background: AcpJson.readOptional<List<BackgroundWork>>(
        map,
        'background',
        (v, p) => AcpJson.expectList<BackgroundWork>(
          v,
          BackgroundWork.fromJson,
          path: p,
        ),
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'stopReason',
    'background',
    '_meta',
  };

  @override
  final List<BackgroundWork>? background;
  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'max_tokens';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
    'stopReason': 'max_tokens',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateMaxTokens &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'IdleStateUpdateMaxTokens(background: $background, meta: $meta, extra: $extra)';
}

/// The active work ended because the Agent reached the maximum number of
/// model requests for the foreground work.
final class IdleStateUpdateMaxTurnRequests extends IdleStateUpdate {
  const IdleStateUpdateMaxTurnRequests({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateMaxTurnRequests.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateMaxTurnRequests(
      background: AcpJson.readOptional<List<BackgroundWork>>(
        map,
        'background',
        (v, p) => AcpJson.expectList<BackgroundWork>(
          v,
          BackgroundWork.fromJson,
          path: p,
        ),
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'stopReason',
    'background',
    '_meta',
  };

  @override
  final List<BackgroundWork>? background;
  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'max_turn_requests';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
    'stopReason': 'max_turn_requests',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateMaxTurnRequests &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'IdleStateUpdateMaxTurnRequests(background: $background, meta: $meta, extra: $extra)';
}

/// The active work ended because the Agent refused to continue.
final class IdleStateUpdateRefusal extends IdleStateUpdate {
  const IdleStateUpdateRefusal({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateRefusal.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateRefusal(
      background: AcpJson.readOptional<List<BackgroundWork>>(
        map,
        'background',
        (v, p) => AcpJson.expectList<BackgroundWork>(
          v,
          BackgroundWork.fromJson,
          path: p,
        ),
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'stopReason',
    'background',
    '_meta',
  };

  @override
  final List<BackgroundWork>? background;
  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'refusal';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
    'stopReason': 'refusal',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateRefusal &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'IdleStateUpdateRefusal(background: $background, meta: $meta, extra: $extra)';
}

/// The user or Client chose to stop the work: via `session/cancel`, by
/// closing the session, or through an interaction the Agent offers, such
/// as a permission option that tells the Agent to stop. A child session
/// also reports this reason when its parent cancels its work. Other work
/// the Agent stops for its own reasons uses another reason, such as
/// `error` for an internal timeout.
///
/// Agents MUST report this stop reason on an idle `state_update` when
/// cancellation ends active foreground work, even if aborting causes
/// exceptions. Agents MUST catch these errors and report `cancelled`, not
/// `error`.
final class IdleStateUpdateCancelled extends IdleStateUpdate {
  const IdleStateUpdateCancelled({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateCancelled.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateCancelled(
      background: AcpJson.readOptional<List<BackgroundWork>>(
        map,
        'background',
        (v, p) => AcpJson.expectList<BackgroundWork>(
          v,
          BackgroundWork.fromJson,
          path: p,
        ),
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'stopReason',
    'background',
    '_meta',
  };

  @override
  final List<BackgroundWork>? background;
  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'cancelled';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
    'stopReason': 'cancelled',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateCancelled &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'IdleStateUpdateCancelled(background: $background, meta: $meta, extra: $extra)';
}

/// The active work ended because something failed.
///
/// This includes pre-insertion foreground work. A prompt failure before
/// insertion also requires an error response to `session/prompt`. After
/// insertion, the prompt's response remains successful.
final class IdleStateUpdateError extends IdleStateUpdate {
  const IdleStateUpdateError({
    this.background,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateError.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateError(
      background: AcpJson.readOptional<List<BackgroundWork>>(
        map,
        'background',
        (v, p) => AcpJson.expectList<BackgroundWork>(
          v,
          BackgroundWork.fromJson,
          path: p,
        ),
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: ErrorStopReason._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'stopReason',
    'background',
    '_meta',
  };

  @override
  final List<BackgroundWork>? background;
  @override
  final Map<String, Object?>? meta;
  final ErrorStopReason value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'error';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
    'stopReason': 'error',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateError &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'IdleStateUpdateError(background: $background, meta: $meta, value: $value, extra: $extra)';
}

/// No stop reason: `stopReason` is omitted or `null`.
final class IdleStateUpdateNone extends IdleStateUpdate {
  const IdleStateUpdateNone({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateNone.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateNone(
      background: AcpJson.readOptional<List<BackgroundWork>>(
        map,
        'background',
        (v, p) => AcpJson.expectList<BackgroundWork>(
          v,
          BackgroundWork.fromJson,
          path: p,
        ),
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'stopReason',
    'background',
    '_meta',
  };

  @override
  final List<BackgroundWork>? background;
  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String? get discriminator => null;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateNone &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'IdleStateUpdateNone(background: $background, meta: $meta, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [IdleStateUpdate] variants.
final class IdleStateUpdateUnknown extends IdleStateUpdate {
  const IdleStateUpdateUnknown({
    this.background,
    this.meta,
    this.discriminator,
    required this.rawJson,
  });

  factory IdleStateUpdateUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['stopReason'];
    return IdleStateUpdateUnknown(
      background: AcpJson.readOptional<List<BackgroundWork>>(
        map,
        'background',
        (v, p) => AcpJson.expectList<BackgroundWork>(
          v,
          BackgroundWork.fromJson,
          path: p,
        ),
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final List<BackgroundWork>? background;
  @override
  final Map<String, Object?>? meta;
  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'IdleStateUpdateUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// An image provided to or from an LLM.
final class ImageContent {
  const ImageContent({
    required this.data,
    required this.mimeType,
    this.uri,
    this.annotations,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ImageContent.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ImageContent _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ImageContent(
    data: AcpJson.readRequired<String>(
      map,
      'data',
      AcpJson.expectString,
      parentPath: path,
    ),
    mimeType: AcpJson.readRequired<MediaType>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
    ),
    uri: AcpJson.readOptional<String>(
      map,
      'uri',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'data',
    'mimeType',
    'uri',
    'annotations',
    '_meta',
  };

  /// Base64-encoded media payload.
  final String data;

  /// MIME type describing the encoded media payload.
  final MediaType mimeType;

  /// URI associated with this resource or media payload.
  ///
  /// Omitted and `null` are equivalent and mean no URI is associated with the image.
  final String? uri;

  /// Optional annotations that help Clients decide how to display or route this content.
  ///
  /// Omitted and `null` are equivalent and mean no annotations are provided.
  final Annotations? annotations;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'data': data,
    'mimeType': mimeType,
    if (uri != null) 'uri': uri!,
    if (annotations != null) 'annotations': annotations!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ImageContent copyWith({
    String? data,
    MediaType? mimeType,
    Object? uri = acpUnset,
    Object? annotations = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ImageContent(
    data: data ?? this.data,
    mimeType: mimeType ?? this.mimeType,
    uri: identical(uri, acpUnset) ? this.uri : uri as String?,
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImageContent &&
          AcpJson.deepEquals(other.data, data) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.uri, uri) &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(data),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(uri),
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ImageContent(data: $data, mimeType: $mimeType, uri: $uri, annotations: $annotations, meta: $meta)';
}

/// Metadata about the implementation of the Client or Agent.
/// Describes the name and version of an ACP implementation, with an optional
/// title for UI representation.
final class Implementation {
  const Implementation({
    required this.name,
    this.title,
    required this.version,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Implementation.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Implementation _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Implementation(
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    version: AcpJson.readRequired<String>(
      map,
      'version',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'name',
    'title',
    'version',
    '_meta',
  };

  /// Name intended for programmatic or logical use. It can also serve as the
  /// plain-text display name when `title` is absent.
  final String name;

  /// Optional human-readable title chosen to make the implementation easy to
  /// recognize in the user interface. The title is plain text.
  ///
  /// Omission and `null` are equivalent. When displaying an implementation without a title,
  /// the receiver SHOULD use `name`.
  final String? title;

  /// Version of the implementation. Can be displayed to the user or used
  /// for debugging or metrics purposes. (e.g. "1.0.0").
  final String version;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'name': name,
    if (title != null) 'title': title!,
    'version': version,
    if (meta != null) '_meta': meta!,
  };

  Implementation copyWith({
    String? name,
    Object? title = acpUnset,
    String? version,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Implementation(
    name: name ?? this.name,
    title: identical(title, acpUnset) ? this.title : title as String?,
    version: version ?? this.version,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Implementation &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.version, version) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(name),
    AcpJson.deepHash(title),
    AcpJson.deepHash(version),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'Implementation(name: $name, title: $title, version: $version, meta: $meta)';
}

/// One entry in the `configOptions` array of a session setup request.
///
/// The entry uses the same fields as `session/set_config_option` except `sessionId`.
/// The Agent MUST reject the request with `-32602` (Invalid params) if it does
/// not support the value `type`, even when the `configId` is unknown.
///
/// For a valid request, the Agent MUST ignore an entry if the `configId` is unknown,
/// the option expects a different value type, or the option does not accept the
/// value when the Agent processes the entry. For example, a `select` option expects
/// an ID. An Agent that supports `boolean` values ignores a boolean for that option.
///
/// See protocol docs: [Initial values](https://agentclientprotocol.com/protocol/v2/session-config-options#initial-values)
sealed class InitialSessionConfigOption {
  const InitialSessionConfigOption();

  /// The ID of the configuration option to set.
  SessionConfigId get configId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  Map<String, Object?>? get meta;

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory InitialSessionConfigOption.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'id':
        return InitialSessionConfigOptionId.fromJson(map, path);
      case 'boolean':
        return InitialSessionConfigOptionBoolean.fromJson(map, path);
      default:
        return InitialSessionConfigOptionUnknown.fromJson(map, path);
    }
  }
}

/// A `SessionConfigValueId` string value (`type: "id"`).
final class InitialSessionConfigOptionId extends InitialSessionConfigOption {
  const InitialSessionConfigOptionId({
    required this.configId,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory InitialSessionConfigOptionId.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return InitialSessionConfigOptionId(
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: AcpJson.readRequired<SessionConfigValueId>(
        map,
        'value',
        AcpJson.expectString,
        parentPath: path,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'type',
    'configId',
    '_meta',
    'value',
  };

  @override
  final SessionConfigId configId;
  @override
  final Map<String, Object?>? meta;

  /// The value ID.
  final SessionConfigValueId value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'id';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'configId': configId,
    if (meta != null) '_meta': meta!,
    'value': value,
    'type': 'id',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InitialSessionConfigOptionId &&
          AcpJson.deepEquals(other.configId, configId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(configId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'InitialSessionConfigOptionId(configId: $configId, meta: $meta, value: $value, extra: $extra)';
}

/// A boolean value (`type: "boolean"`).
final class InitialSessionConfigOptionBoolean
    extends InitialSessionConfigOption {
  const InitialSessionConfigOptionBoolean({
    required this.configId,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory InitialSessionConfigOptionBoolean.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return InitialSessionConfigOptionBoolean(
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: AcpJson.readRequired<bool>(
        map,
        'value',
        AcpJson.expectBool,
        parentPath: path,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'type',
    'configId',
    '_meta',
    'value',
  };

  @override
  final SessionConfigId configId;
  @override
  final Map<String, Object?>? meta;

  /// The boolean value.
  final bool value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'boolean';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'configId': configId,
    if (meta != null) '_meta': meta!,
    'value': value,
    'type': 'boolean',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InitialSessionConfigOptionBoolean &&
          AcpJson.deepEquals(other.configId, configId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(configId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'InitialSessionConfigOptionBoolean(configId: $configId, meta: $meta, value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [InitialSessionConfigOption] variants.
final class InitialSessionConfigOptionUnknown
    extends InitialSessionConfigOption {
  const InitialSessionConfigOptionUnknown({
    required this.configId,
    this.meta,
    this.discriminator,
    required this.rawJson,
  });

  factory InitialSessionConfigOptionUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return InitialSessionConfigOptionUnknown(
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final SessionConfigId configId;
  @override
  final Map<String, Object?>? meta;
  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InitialSessionConfigOptionUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'InitialSessionConfigOptionUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Request parameters for the initialize method.
///
/// Sent by the Client to establish connection and negotiate capabilities.
///
/// See protocol docs: [Initialization](https://agentclientprotocol.com/protocol/v2/initialization)
final class InitializeRequest {
  const InitializeRequest({
    required this.protocolVersion,
    required this.info,
    this.capabilities = const ClientCapabilities(),
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory InitializeRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static InitializeRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => InitializeRequest(
    protocolVersion: AcpJson.readRequired<ProtocolVersion>(
      map,
      'protocolVersion',
      AcpJson.expectInt,
      parentPath: path,
    ),
    info: AcpJson.readRequired<Implementation>(
      map,
      'info',
      Implementation.fromJson,
      parentPath: path,
    ),
    capabilities: AcpJson.readWithDefault<ClientCapabilities>(
      map,
      'capabilities',
      ClientCapabilities.fromJson,
      () => const ClientCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'protocolVersion',
    'info',
    'capabilities',
    '_meta',
  };

  /// The latest protocol version supported by the Client.
  final ProtocolVersion protocolVersion;

  /// Information about the implementation sending this initialize request.
  final Implementation info;

  /// Capabilities supported by the Client.
  final ClientCapabilities capabilities;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'protocolVersion': protocolVersion,
    'info': info.toJson(),
    'capabilities': capabilities.toJson(),
    if (meta != null) '_meta': meta!,
  };

  InitializeRequest copyWith({
    ProtocolVersion? protocolVersion,
    Implementation? info,
    ClientCapabilities? capabilities,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => InitializeRequest(
    protocolVersion: protocolVersion ?? this.protocolVersion,
    info: info ?? this.info,
    capabilities: capabilities ?? this.capabilities,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InitializeRequest &&
          AcpJson.deepEquals(other.protocolVersion, protocolVersion) &&
          AcpJson.deepEquals(other.info, info) &&
          AcpJson.deepEquals(other.capabilities, capabilities) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(protocolVersion),
    AcpJson.deepHash(info),
    AcpJson.deepHash(capabilities),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'InitializeRequest(protocolVersion: $protocolVersion, info: $info, capabilities: $capabilities, meta: $meta)';
}

/// Response to the `initialize` method.
///
/// Contains the negotiated protocol version and Agent capabilities.
///
/// See protocol docs: [Initialization](https://agentclientprotocol.com/protocol/v2/initialization)
final class InitializeResponse {
  const InitializeResponse({
    required this.protocolVersion,
    required this.info,
    this.capabilities = const AgentCapabilities(),
    this.authMethods,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory InitializeResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static InitializeResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => InitializeResponse(
    protocolVersion: AcpJson.readRequired<ProtocolVersion>(
      map,
      'protocolVersion',
      AcpJson.expectInt,
      parentPath: path,
    ),
    info: AcpJson.readRequired<Implementation>(
      map,
      'info',
      Implementation.fromJson,
      parentPath: path,
    ),
    capabilities: AcpJson.readWithDefault<AgentCapabilities>(
      map,
      'capabilities',
      AgentCapabilities.fromJson,
      () => const AgentCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    authMethods: AcpJson.readOptional<List<AuthMethod>>(
      map,
      'authMethods',
      (v, p) => AcpJson.expectList<AuthMethod>(
        v,
        AuthMethod.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'protocolVersion',
    'info',
    'capabilities',
    'authMethods',
    '_meta',
  };

  /// The highest protocol version supported by the Agent that is at or below
  /// the version requested by the Client. If no such version exists,
  /// initialization fails with error code -32022.
  ///
  /// The Client MUST check that it supports this version and SHOULD disconnect
  /// if it does not.
  final ProtocolVersion protocolVersion;

  /// Information about the implementation sending this initialize response.
  final Implementation info;

  /// Capabilities supported by the Agent.
  final AgentCapabilities capabilities;

  /// Authentication methods supported by the Agent.
  ///
  /// Optional. Omitted or empty means the Agent does not advertise the
  /// `auth/login` and `auth/logout` methods. Supplying one or more methods means
  /// the Agent MUST support both `auth/login` and `auth/logout`.
  final List<AuthMethod>? authMethods;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'protocolVersion': protocolVersion,
    'info': info.toJson(),
    'capabilities': capabilities.toJson(),
    if (authMethods != null)
      'authMethods': authMethods!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  InitializeResponse copyWith({
    ProtocolVersion? protocolVersion,
    Implementation? info,
    AgentCapabilities? capabilities,
    Object? authMethods = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => InitializeResponse(
    protocolVersion: protocolVersion ?? this.protocolVersion,
    info: info ?? this.info,
    capabilities: capabilities ?? this.capabilities,
    authMethods: identical(authMethods, acpUnset)
        ? this.authMethods
        : authMethods as List<AuthMethod>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InitializeResponse &&
          AcpJson.deepEquals(other.protocolVersion, protocolVersion) &&
          AcpJson.deepEquals(other.info, info) &&
          AcpJson.deepEquals(other.capabilities, capabilities) &&
          AcpJson.deepEquals(other.authMethods, authMethods) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(protocolVersion),
    AcpJson.deepHash(info),
    AcpJson.deepHash(capabilities),
    AcpJson.deepHash(authMethods),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'InitializeResponse(protocolVersion: $protocolVersion, info: $info, capabilities: $capabilities, authMethods: $authMethods, meta: $meta)';
}

/// Schema for integer properties in an elicitation form.
final class IntegerPropertySchema {
  const IntegerPropertySchema({
    this.title,
    this.description,
    this.minimum,
    this.maximum,
    this.defaultField,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IntegerPropertySchema.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static IntegerPropertySchema _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => IntegerPropertySchema(
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    minimum: AcpJson.readOptional<int>(
      map,
      'minimum',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: false,
    ),
    maximum: AcpJson.readOptional<int>(
      map,
      'maximum',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: false,
    ),
    defaultField: AcpJson.readOptional<int>(
      map,
      'default',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'title',
    'description',
    'minimum',
    'maximum',
    'default',
    '_meta',
  };

  /// Optional plain-text label for this field in the form.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Plain-text help for the user filling out this field.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// Minimum value (inclusive).
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no inclusive lower bound.
  final int? minimum;

  /// Maximum value (inclusive).
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no inclusive upper bound.
  final int? maximum;

  /// Default value.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no default value is provided.
  final int? defaultField;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (title != null) 'title': title!,
    if (description != null) 'description': description!,
    if (minimum != null) 'minimum': minimum!,
    if (maximum != null) 'maximum': maximum!,
    if (defaultField != null) 'default': defaultField!,
    if (meta != null) '_meta': meta!,
  };

  IntegerPropertySchema copyWith({
    Object? title = acpUnset,
    Object? description = acpUnset,
    Object? minimum = acpUnset,
    Object? maximum = acpUnset,
    Object? defaultField = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => IntegerPropertySchema(
    title: identical(title, acpUnset) ? this.title : title as String?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    minimum: identical(minimum, acpUnset) ? this.minimum : minimum as int?,
    maximum: identical(maximum, acpUnset) ? this.maximum : maximum as int?,
    defaultField: identical(defaultField, acpUnset)
        ? this.defaultField
        : defaultField as int?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IntegerPropertySchema &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.minimum, minimum) &&
          AcpJson.deepEquals(other.maximum, maximum) &&
          AcpJson.deepEquals(other.defaultField, defaultField) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(minimum),
    AcpJson.deepHash(maximum),
    AcpJson.deepHash(defaultField),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'IntegerPropertySchema(title: $title, description: $description, minimum: $minimum, maximum: $maximum, defaultField: $defaultField, meta: $meta)';
}

/// Request parameters for listing existing sessions.
///
/// `session/list` is read-only. It does not resume or modify any session.
final class ListSessionsRequest {
  const ListSessionsRequest({
    this.cwd,
    this.cursor,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ListSessionsRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ListSessionsRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ListSessionsRequest(
    cwd: AcpJson.readOptional<AbsolutePath>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    cursor: AcpJson.readOptional<SessionListCursor>(
      map,
      'cursor',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'cwd', 'cursor', '_meta'};

  /// The absolute path of the working directory to match. The Agent MUST
  /// reject a relative path with `-32602` (Invalid params).
  ///
  /// Only sessions with the same `cwd` match. The filter excludes subdirectories
  /// and paths listed only in `additionalDirectories`. The Agent MAY normalize
  /// paths before comparing them.
  ///
  /// Optional. Omitted and `null` both disable this filter. Clients keep the
  /// same value when following `nextCursor`.
  final AbsolutePath? cwd;

  /// Opaque cursor token from a previous response's nextCursor field for cursor-based pagination
  ///
  /// Omitted and `null` are equivalent and mean the first page is requested.
  final SessionListCursor? cursor;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (cwd != null) 'cwd': cwd!,
    if (cursor != null) 'cursor': cursor!,
    if (meta != null) '_meta': meta!,
  };

  ListSessionsRequest copyWith({
    Object? cwd = acpUnset,
    Object? cursor = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ListSessionsRequest(
    cwd: identical(cwd, acpUnset) ? this.cwd : cwd as AbsolutePath?,
    cursor: identical(cursor, acpUnset)
        ? this.cursor
        : cursor as SessionListCursor?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListSessionsRequest &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(other.cursor, cursor) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(cursor),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ListSessionsRequest(cwd: $cwd, cursor: $cursor, meta: $meta)';
}

/// Response from listing sessions.
final class ListSessionsResponse {
  const ListSessionsResponse({
    required this.sessions,
    this.nextCursor,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ListSessionsResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ListSessionsResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ListSessionsResponse(
    sessions: AcpJson.readRequired<List<SessionInfo>>(
      map,
      'sessions',
      (v, p) => AcpJson.expectList<SessionInfo>(
        v,
        SessionInfo.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
    ),
    nextCursor: AcpJson.readOptional<SessionListCursor>(
      map,
      'nextCursor',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessions',
    'nextCursor',
    '_meta',
  };

  /// Array of session information objects.
  ///
  /// Agents SHOULD return the sessions with the most recent activity first.
  final List<SessionInfo> sessions;

  /// Opaque cursor token. If present, pass this in the next request's cursor parameter
  /// to fetch the next page. Omitted and `null` are equivalent and mean there are no more
  /// results. An empty string is a valid cursor, not the end of results.
  final SessionListCursor? nextCursor;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessions': sessions.map<Object?>((item) => item.toJson()).toList(),
    if (nextCursor != null) 'nextCursor': nextCursor!,
    if (meta != null) '_meta': meta!,
  };

  ListSessionsResponse copyWith({
    List<SessionInfo>? sessions,
    Object? nextCursor = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ListSessionsResponse(
    sessions: sessions ?? this.sessions,
    nextCursor: identical(nextCursor, acpUnset)
        ? this.nextCursor
        : nextCursor as SessionListCursor?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListSessionsResponse &&
          AcpJson.deepEquals(other.sessions, sessions) &&
          AcpJson.deepEquals(other.nextCursor, nextCursor) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessions),
    AcpJson.deepHash(nextCursor),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ListSessionsResponse(sessions: $sessions, nextCursor: $nextCursor, meta: $meta)';
}

/// Request parameters for the `auth/login` method.
///
/// Specifies which authentication method to use.
///
/// Agents MUST support this method when their `initialize` response included
/// a non-empty `authMethods` list. Clients MUST NOT call this method
/// when `authMethods` was omitted or empty.
final class LoginAuthRequest {
  const LoginAuthRequest({
    required this.methodId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory LoginAuthRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LoginAuthRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LoginAuthRequest(
    methodId: AcpJson.readRequired<AuthMethodId>(
      map,
      'methodId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'methodId', '_meta'};

  /// The ID of the authentication method to use.
  /// Must be one of the methods advertised in the initialize response.
  final AuthMethodId methodId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'methodId': methodId,
    if (meta != null) '_meta': meta!,
  };

  LoginAuthRequest copyWith({
    AuthMethodId? methodId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LoginAuthRequest(
    methodId: methodId ?? this.methodId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoginAuthRequest &&
          AcpJson.deepEquals(other.methodId, methodId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(methodId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'LoginAuthRequest(methodId: $methodId, meta: $meta)';
}

/// Response to the `auth/login` method.
final class LoginAuthResponse {
  const LoginAuthResponse({this.meta, this.extra = const <String, Object?>{}});

  factory LoginAuthResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LoginAuthResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LoginAuthResponse(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  LoginAuthResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LoginAuthResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoginAuthResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'LoginAuthResponse(meta: $meta)';
}

/// Request parameters for the `auth/logout` method.
///
/// Terminates the current authenticated session.
///
/// Agents MUST support this method when their `initialize` response included
/// a non-empty `authMethods` list. Clients MUST NOT call this method
/// when `authMethods` was omitted or empty.
final class LogoutAuthRequest {
  const LogoutAuthRequest({this.meta, this.extra = const <String, Object?>{}});

  factory LogoutAuthRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LogoutAuthRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LogoutAuthRequest(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  LogoutAuthRequest copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LogoutAuthRequest(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogoutAuthRequest &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'LogoutAuthRequest(meta: $meta)';
}

/// Response to the `auth/logout` method.
final class LogoutAuthResponse {
  const LogoutAuthResponse({this.meta, this.extra = const <String, Object?>{}});

  factory LogoutAuthResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LogoutAuthResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LogoutAuthResponse(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  LogoutAuthResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LogoutAuthResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogoutAuthResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'LogoutAuthResponse(meta: $meta)';
}

/// MCP capabilities supported by the Agent for session lifecycle requests.
final class McpCapabilities {
  const McpCapabilities({
    this.stdio,
    this.http,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory McpCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static McpCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => McpCapabilities(
    stdio: AcpJson.readOptional<McpStdioCapabilities>(
      map,
      'stdio',
      McpStdioCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    http: AcpJson.readOptional<McpHttpCapabilities>(
      map,
      'http',
      McpHttpCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'stdio', 'http', '_meta'};

  /// Agent supports `stdio` MCP servers.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports stdio MCP server transports.
  final McpStdioCapabilities? stdio;

  /// Agent supports `http` MCP servers.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports HTTP MCP server transports.
  final McpHttpCapabilities? http;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (stdio != null) 'stdio': stdio!.toJson(),
    if (http != null) 'http': http!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  McpCapabilities copyWith({
    Object? stdio = acpUnset,
    Object? http = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => McpCapabilities(
    stdio: identical(stdio, acpUnset)
        ? this.stdio
        : stdio as McpStdioCapabilities?,
    http: identical(http, acpUnset) ? this.http : http as McpHttpCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpCapabilities &&
          AcpJson.deepEquals(other.stdio, stdio) &&
          AcpJson.deepEquals(other.http, http) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(stdio),
    AcpJson.deepHash(http),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'McpCapabilities(stdio: $stdio, http: $http, meta: $meta)';
}

/// Capabilities for HTTP MCP server transports.
///
/// Supplying `{}` means the Agent supports HTTP MCP server transports.
final class McpHttpCapabilities {
  const McpHttpCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory McpHttpCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static McpHttpCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => McpHttpCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  McpHttpCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => McpHttpCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpHttpCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'McpHttpCapabilities(meta: $meta)';
}

/// Configuration for connecting to an MCP (Model Context Protocol) server.
///
/// MCP servers provide tools and context that the Agent can use when
/// processing prompts.
///
/// See protocol docs: [MCP Servers](https://agentclientprotocol.com/protocol/v2/session-setup#mcp-servers)
sealed class McpServer {
  const McpServer();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory McpServer.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'http':
        return McpServerHttpVariant.fromJson(map, path);
      case 'stdio':
        return McpServerStdioVariant.fromJson(map, path);
      default:
        return McpServerUnknown.fromJson(map, path);
    }
  }
}

/// HTTP transport configuration
///
/// Only available when the Agent capabilities include `session.mcp.http`.
final class McpServerHttpVariant extends McpServer {
  const McpServerHttpVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory McpServerHttpVariant.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return McpServerHttpVariant(
      McpServerHttp._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final McpServerHttp value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'http';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'http',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerHttpVariant &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'McpServerHttpVariant(value: $value, extra: $extra)';
}

/// Stdio transport configuration
///
/// Only available when the Agent capabilities include `session.mcp.stdio`.
final class McpServerStdioVariant extends McpServer {
  const McpServerStdioVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory McpServerStdioVariant.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return McpServerStdioVariant(
      McpServerStdio._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final McpServerStdio value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'stdio';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'stdio',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerStdioVariant &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'McpServerStdioVariant(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [McpServer] variants.
final class McpServerUnknown extends McpServer {
  const McpServerUnknown({this.discriminator, required this.rawJson});

  factory McpServerUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return McpServerUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'McpServerUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// HTTP transport configuration for MCP.
final class McpServerHttp {
  const McpServerHttp({
    required this.name,
    required this.url,
    this.headers = const <HttpHeader>[],
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory McpServerHttp.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static McpServerHttp _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => McpServerHttp(
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    url: AcpJson.readRequired<String>(
      map,
      'url',
      AcpJson.expectString,
      parentPath: path,
    ),
    headers: AcpJson.readWithDefault<List<HttpHeader>>(
      map,
      'headers',
      (v, p) => AcpJson.expectList<HttpHeader>(v, HttpHeader.fromJson, path: p),
      () => const <HttpHeader>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'name',
    'url',
    'headers',
    '_meta',
  };

  /// A human-readable name for this MCP server.
  ///
  /// The Client MUST give each server in `mcpServers` a unique `name`.
  /// The Agent MUST reject duplicate names with `-32602` (Invalid params).
  final String name;

  /// URL to the MCP server.
  final String url;

  /// HTTP headers to set when making requests to the MCP server. Headers the MCP transport
  /// defines are owned by the transport, and Agents use the transport's values for them.
  final List<HttpHeader> headers;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'name': name,
    'url': url,
    'headers': headers.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  McpServerHttp copyWith({
    String? name,
    String? url,
    List<HttpHeader>? headers,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => McpServerHttp(
    name: name ?? this.name,
    url: url ?? this.url,
    headers: headers ?? this.headers,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerHttp &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.url, url) &&
          AcpJson.deepEquals(other.headers, headers) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(name),
    AcpJson.deepHash(url),
    AcpJson.deepHash(headers),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'McpServerHttp(name: $name, url: $url, headers: $headers, meta: $meta)';
}

/// Stdio transport configuration for MCP.
final class McpServerStdio {
  const McpServerStdio({
    required this.name,
    required this.command,
    this.args = const <String>[],
    this.env = const <EnvVariable>[],
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory McpServerStdio.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static McpServerStdio _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => McpServerStdio(
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    command: AcpJson.readRequired<AbsolutePath>(
      map,
      'command',
      AcpJson.expectString,
      parentPath: path,
    ),
    args: AcpJson.readWithDefault<List<String>>(
      map,
      'args',
      AcpJson.expectStringList,
      () => const <String>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    env: AcpJson.readWithDefault<List<EnvVariable>>(
      map,
      'env',
      (v, p) =>
          AcpJson.expectList<EnvVariable>(v, EnvVariable.fromJson, path: p),
      () => const <EnvVariable>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'name',
    'command',
    'args',
    'env',
    '_meta',
  };

  /// A human-readable name for this MCP server.
  ///
  /// The Client MUST give each server in `mcpServers` a unique `name`.
  /// The Agent MUST reject duplicate names with `-32602` (Invalid params).
  final String name;

  /// The Client MUST supply an absolute path to the MCP server executable.
  /// If `command` is relative, the Agent MUST reject the request with
  /// `-32602` (Invalid params).
  final AbsolutePath command;

  /// Command-line arguments to pass to the MCP server.
  final List<String> args;

  /// Environment variables to set when launching the MCP server. Names SHOULD be unique.
  /// Agents MAY reject duplicates with `-32602`, and otherwise the last entry wins.
  final List<EnvVariable> env;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'name': name,
    'command': command,
    'args': args,
    'env': env.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  McpServerStdio copyWith({
    String? name,
    AbsolutePath? command,
    List<String>? args,
    List<EnvVariable>? env,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => McpServerStdio(
    name: name ?? this.name,
    command: command ?? this.command,
    args: args ?? this.args,
    env: env ?? this.env,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerStdio &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.command, command) &&
          AcpJson.deepEquals(other.args, args) &&
          AcpJson.deepEquals(other.env, env) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(name),
    AcpJson.deepHash(command),
    AcpJson.deepHash(args),
    AcpJson.deepHash(env),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'McpServerStdio(name: $name, command: $command, args: $args, env: $env, meta: $meta)';
}

/// Capabilities for stdio MCP server transports.
///
/// Supplying `{}` means the Agent supports stdio MCP server transports.
final class McpStdioCapabilities {
  const McpStdioCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory McpStdioCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static McpStdioCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => McpStdioCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  McpStdioCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => McpStdioCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpStdioCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'McpStdioCapabilities(meta: $meta)';
}

/// An Internet media type identifying the format of protocol content.
typedef MediaType = String;

/// Identifier for a message, unique among messages of the same type within a session.
///
/// Each message type, such as user messages, Agent messages, and Agent thoughts,
/// has its own ID space: messages of different types may share an ID and remain
/// distinct messages.
typedef MessageId = String;

/// Items for a multi-select (array) property schema.
sealed class MultiSelectItems {
  const MultiSelectItems();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory MultiSelectItems.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'string':
        return MultiSelectItemsString.fromJson(map, path);
      default:
        if (tag == null) {
          try {
            return MultiSelectItemsTitled.fromJson(map, path);
          } on AcpFormatException {
            // Try next fallback variant.
          }
        }
        return MultiSelectItemsUnknown.fromJson(map, path);
    }
  }
}

/// Multi-select string items with plain string values.
final class MultiSelectItemsString extends MultiSelectItems {
  const MultiSelectItemsString(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory MultiSelectItemsString.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return MultiSelectItemsString(
      StringMultiSelectItems._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final StringMultiSelectItems value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'string';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'string',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MultiSelectItemsString &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'MultiSelectItemsString(value: $value, extra: $extra)';
}

/// Titled multi-select items with human-readable labels.
///
/// As in MCP, titled items omit `type` and are identified by `anyOf`.
final class MultiSelectItemsTitled extends MultiSelectItems {
  const MultiSelectItemsTitled(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory MultiSelectItemsTitled.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return MultiSelectItemsTitled(TitledMultiSelectItems._fromMap(map, path));
  }

  final TitledMultiSelectItems value;
  final Map<String, Object?> extra;

  @override
  String? get discriminator => null;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MultiSelectItemsTitled &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'MultiSelectItemsTitled(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [MultiSelectItems] variants.
final class MultiSelectItemsUnknown extends MultiSelectItems {
  const MultiSelectItemsUnknown({this.discriminator, required this.rawJson});

  factory MultiSelectItemsUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return MultiSelectItemsUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MultiSelectItemsUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'MultiSelectItemsUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Schema for multi-select (array) properties in an elicitation form.
final class MultiSelectPropertySchema {
  const MultiSelectPropertySchema({
    this.title,
    this.description,
    this.minItems,
    this.maxItems,
    required this.items,
    this.defaultField,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory MultiSelectPropertySchema.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static MultiSelectPropertySchema _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => MultiSelectPropertySchema(
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    minItems: AcpJson.readOptional<int>(
      map,
      'minItems',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: false,
    ),
    maxItems: AcpJson.readOptional<int>(
      map,
      'maxItems',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: false,
    ),
    items: AcpJson.readRequired<MultiSelectItems>(
      map,
      'items',
      MultiSelectItems.fromJson,
      parentPath: path,
    ),
    defaultField: AcpJson.readOptional<List<String>>(
      map,
      'default',
      (v, p) => AcpJson.expectStringList(v, p, true),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'title',
    'description',
    'minItems',
    'maxItems',
    'items',
    'default',
    '_meta',
  };

  /// Optional plain-text label for this field in the form.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Plain-text help for the user filling out this field.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// Minimum number of items to select.
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no minimum selection count.
  final int? minItems;

  /// Maximum number of items to select.
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no maximum selection count.
  final int? maxItems;

  /// The items definition describing allowed values.
  final MultiSelectItems items;

  /// Default selected values.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no default selections are provided.
  final List<String>? defaultField;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (title != null) 'title': title!,
    if (description != null) 'description': description!,
    if (minItems != null) 'minItems': minItems!,
    if (maxItems != null) 'maxItems': maxItems!,
    'items': items.toJson(),
    if (defaultField != null) 'default': defaultField!,
    if (meta != null) '_meta': meta!,
  };

  MultiSelectPropertySchema copyWith({
    Object? title = acpUnset,
    Object? description = acpUnset,
    Object? minItems = acpUnset,
    Object? maxItems = acpUnset,
    MultiSelectItems? items,
    Object? defaultField = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => MultiSelectPropertySchema(
    title: identical(title, acpUnset) ? this.title : title as String?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    minItems: identical(minItems, acpUnset) ? this.minItems : minItems as int?,
    maxItems: identical(maxItems, acpUnset) ? this.maxItems : maxItems as int?,
    items: items ?? this.items,
    defaultField: identical(defaultField, acpUnset)
        ? this.defaultField
        : defaultField as List<String>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MultiSelectPropertySchema &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.minItems, minItems) &&
          AcpJson.deepEquals(other.maxItems, maxItems) &&
          AcpJson.deepEquals(other.items, items) &&
          AcpJson.deepEquals(other.defaultField, defaultField) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(minItems),
    AcpJson.deepHash(maxItems),
    AcpJson.deepHash(items),
    AcpJson.deepHash(defaultField),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'MultiSelectPropertySchema(title: $title, description: $description, minItems: $minItems, maxItems: $maxItems, items: $items, defaultField: $defaultField, meta: $meta)';
}

/// Request parameters for creating a new session.
///
/// See protocol docs: [Creating a Session](https://agentclientprotocol.com/protocol/v2/session-setup#creating-a-session)
final class NewSessionRequest {
  const NewSessionRequest({
    required this.cwd,
    this.additionalDirectories = const <AbsolutePath>[],
    this.mcpServers = const <McpServer>[],
    this.systemPrompt,
    this.configOptions = const <InitialSessionConfigOption>[],
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory NewSessionRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static NewSessionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => NewSessionRequest(
    cwd: AcpJson.readRequired<AbsolutePath>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<AbsolutePath>>(
      map,
      'additionalDirectories',
      (v, p) =>
          AcpJson.expectList<AbsolutePath>(v, AcpJson.expectString, path: p),
      () => const <AbsolutePath>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    mcpServers: AcpJson.readWithDefault<List<McpServer>>(
      map,
      'mcpServers',
      (v, p) => AcpJson.expectList<McpServer>(v, McpServer.fromJson, path: p),
      () => const <McpServer>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    systemPrompt: AcpJson.readOptional<SystemPrompt>(
      map,
      'systemPrompt',
      SystemPrompt.fromJson,
      parentPath: path,
      defaultOnError: false,
    ),
    configOptions: AcpJson.readWithDefault<List<InitialSessionConfigOption>>(
      map,
      'configOptions',
      (v, p) => AcpJson.expectList<InitialSessionConfigOption>(
        v,
        InitialSessionConfigOption.fromJson,
        path: p,
      ),
      () => const <InitialSessionConfigOption>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'cwd',
    'additionalDirectories',
    'mcpServers',
    'systemPrompt',
    'configOptions',
    '_meta',
  };

  /// The working directory for this session. The Client MUST send an absolute path.
  /// If `cwd` is relative, the Agent MUST reject the request with `-32602` (Invalid params).
  final AbsolutePath cwd;

  /// Additional workspace roots for this session. Each path MUST be absolute.
  ///
  /// These expand the session's workspace scope without changing `cwd`, which
  /// remains the base for relative paths. When omitted or empty, no
  /// additional roots are activated for the new session.
  final List<AbsolutePath> additionalDirectories;

  /// List of MCP (Model Context Protocol) servers for the Agent to connect to.
  final List<McpServer> mcpServers;

  /// System-level instructions for the new session.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent uses its
  /// own default instructions. Clients MUST only send this when the Agent
  /// advertises `session.systemPrompt`.
  final SystemPrompt? systemPrompt;

  /// Initial values for the new session's configuration options.
  ///
  /// Clients MUST NOT send `configOptions` unless the Agent advertises `session.options`.
  /// If a Client includes this field, it MUST send an array. Omit the field or
  /// send `[]` to use the Agent's defaults.
  ///
  /// The Agent MUST reject the request with `-32602` (Invalid params) for a
  /// malformed entry, a duplicate `configId`, or a value `type` it does not support.
  /// These checks apply even when the `configId` is unknown.
  ///
  /// If the request passes these checks, the Agent applies the entries in order.
  /// It MUST ignore an entry if the `configId` is unknown, the option expects a
  /// different value type, or the option does not accept the value at that point.
  ///
  /// The Agent MUST return the session's current option values in `configOptions`.
  /// It SHOULD NOT send `config_option_update` notifications for these entries.
  /// It SHOULD NOT send other `session/update` notifications caused by these
  /// entries before it responds.
  final List<InitialSessionConfigOption> configOptions;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'cwd': cwd,
    'additionalDirectories': additionalDirectories,
    'mcpServers': mcpServers.map<Object?>((item) => item.toJson()).toList(),
    if (systemPrompt != null) 'systemPrompt': systemPrompt!.toJson(),
    'configOptions': configOptions
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  NewSessionRequest copyWith({
    AbsolutePath? cwd,
    List<AbsolutePath>? additionalDirectories,
    List<McpServer>? mcpServers,
    Object? systemPrompt = acpUnset,
    List<InitialSessionConfigOption>? configOptions,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => NewSessionRequest(
    cwd: cwd ?? this.cwd,
    additionalDirectories: additionalDirectories ?? this.additionalDirectories,
    mcpServers: mcpServers ?? this.mcpServers,
    systemPrompt: identical(systemPrompt, acpUnset)
        ? this.systemPrompt
        : systemPrompt as SystemPrompt?,
    configOptions: configOptions ?? this.configOptions,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NewSessionRequest &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(
            other.additionalDirectories,
            additionalDirectories,
          ) &&
          AcpJson.deepEquals(other.mcpServers, mcpServers) &&
          AcpJson.deepEquals(other.systemPrompt, systemPrompt) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(mcpServers),
    AcpJson.deepHash(systemPrompt),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'NewSessionRequest(cwd: $cwd, additionalDirectories: $additionalDirectories, mcpServers: $mcpServers, systemPrompt: $systemPrompt, configOptions: $configOptions, meta: $meta)';
}

/// Response from creating a new session.
///
/// New sessions default to `idle` until a state update reports otherwise.
/// Updates may arrive before or after this response. Clients MUST NOT overwrite
/// an already-reported state when the response arrives.
///
/// An Agent whose new session is not `idle` MUST send the session's
/// `state_update` after this response.
///
/// See protocol docs: [Creating a Session](https://agentclientprotocol.com/protocol/v2/session-setup#creating-a-session)
final class NewSessionResponse {
  const NewSessionResponse({
    required this.sessionId,
    this.configOptions,
    this.availableCommands,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory NewSessionResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static NewSessionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => NewSessionResponse(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    configOptions: AcpJson.readOptional<List<SessionConfigOption>>(
      map,
      'configOptions',
      (v, p) => AcpJson.expectList<SessionConfigOption>(
        v,
        SessionConfigOption.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    availableCommands: AcpJson.readOptional<List<AvailableCommand>>(
      map,
      'availableCommands',
      (v, p) => AcpJson.expectList<AvailableCommand>(
        v,
        AvailableCommand.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'configOptions',
    'availableCommands',
    '_meta',
  };

  /// Unique identifier for the created session.
  ///
  /// Used in all subsequent requests for this conversation.
  final SessionId sessionId;

  /// Initial session configuration options.
  ///
  /// Optional. Omitted or empty means no config options are advertised.
  /// Senders MUST use an array, not `null`.
  /// Later `config_option_update` notifications replace this list.
  final List<SessionConfigOption>? configOptions;

  /// Initial commands the Agent can execute in this session.
  ///
  /// Optional. Omitted or empty means no initial commands are advertised.
  /// Senders MUST use an array, not `null`.
  /// Later `available_commands_update` notifications replace this list.
  final List<AvailableCommand>? availableCommands;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (configOptions != null)
      'configOptions': configOptions!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (availableCommands != null)
      'availableCommands': availableCommands!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  NewSessionResponse copyWith({
    SessionId? sessionId,
    Object? configOptions = acpUnset,
    Object? availableCommands = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => NewSessionResponse(
    sessionId: sessionId ?? this.sessionId,
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as List<SessionConfigOption>?,
    availableCommands: identical(availableCommands, acpUnset)
        ? this.availableCommands
        : availableCommands as List<AvailableCommand>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NewSessionResponse &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.availableCommands, availableCommands) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(availableCommands),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'NewSessionResponse(sessionId: $sessionId, configOptions: $configOptions, availableCommands: $availableCommands, meta: $meta)';
}

/// Fire-and-forget information for the user.
///
/// Notices are live events rather than session history. Agents MUST NOT rely on
/// a notice being received, displayed, or seen by the user.
/// No Client capability is required, and Clients MAY ignore notices.
///
/// See protocol docs: [Session Notices](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#session-notices)
final class Notice {
  const Notice({
    required this.severity,
    required this.title,
    this.description,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Notice.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Notice _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Notice(
    severity: AcpJson.readRequired<NoticeSeverity>(
      map,
      'severity',
      NoticeSeverity.fromJson,
      parentPath: path,
    ),
    title: AcpJson.readRequired<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'severity',
    'title',
    'description',
    '_meta',
  };

  /// Presentation severity hint.
  final NoticeSeverity severity;

  /// Required non-empty plain-text title that can stand alone.
  final String title;

  /// Optional plain-text detail or guidance.
  ///
  /// Omitted and `null` are equivalent and mean no description was supplied.
  final String? description;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'severity': severity.toJson(),
    'title': title,
    if (description != null) 'description': description!,
    if (meta != null) '_meta': meta!,
  };

  Notice copyWith({
    NoticeSeverity? severity,
    String? title,
    Object? description = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Notice(
    severity: severity ?? this.severity,
    title: title ?? this.title,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Notice &&
          AcpJson.deepEquals(other.severity, severity) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(severity),
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'Notice(severity: $severity, title: $title, description: $description, meta: $meta)';
}

/// Severity hint for a session notice.
extension type const NoticeSeverity(String value) {
  factory NoticeSeverity.fromJson(Object? json, [String path = r'$']) =>
      NoticeSeverity(AcpJson.expectString(json, path));

  /// Informational notice.
  static const NoticeSeverity info = NoticeSeverity('info');

  /// Warning notice.
  static const NoticeSeverity warning = NoticeSeverity('warning');

  /// Error notice.
  static const NoticeSeverity error = NoticeSeverity('error');

  /// All specification-defined values for [NoticeSeverity].
  static const List<NoticeSeverity> values = <NoticeSeverity>[
    info,
    warning,
    error,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Schema for number (floating-point) properties in an elicitation form.
final class NumberPropertySchema {
  const NumberPropertySchema({
    this.title,
    this.description,
    this.minimum,
    this.maximum,
    this.defaultField,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory NumberPropertySchema.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static NumberPropertySchema _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => NumberPropertySchema(
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    minimum: AcpJson.readOptional<double>(
      map,
      'minimum',
      AcpJson.expectDouble,
      parentPath: path,
      defaultOnError: false,
    ),
    maximum: AcpJson.readOptional<double>(
      map,
      'maximum',
      AcpJson.expectDouble,
      parentPath: path,
      defaultOnError: false,
    ),
    defaultField: AcpJson.readOptional<double>(
      map,
      'default',
      AcpJson.expectDouble,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'title',
    'description',
    'minimum',
    'maximum',
    'default',
    '_meta',
  };

  /// Optional plain-text label for this field in the form.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Plain-text help for the user filling out this field.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// Minimum value (inclusive).
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no inclusive lower bound.
  final double? minimum;

  /// Maximum value (inclusive).
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no inclusive upper bound.
  final double? maximum;

  /// Default value.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no default value is provided.
  final double? defaultField;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (title != null) 'title': title!,
    if (description != null) 'description': description!,
    if (minimum != null) 'minimum': minimum!,
    if (maximum != null) 'maximum': maximum!,
    if (defaultField != null) 'default': defaultField!,
    if (meta != null) '_meta': meta!,
  };

  NumberPropertySchema copyWith({
    Object? title = acpUnset,
    Object? description = acpUnset,
    Object? minimum = acpUnset,
    Object? maximum = acpUnset,
    Object? defaultField = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => NumberPropertySchema(
    title: identical(title, acpUnset) ? this.title : title as String?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    minimum: identical(minimum, acpUnset) ? this.minimum : minimum as double?,
    maximum: identical(maximum, acpUnset) ? this.maximum : maximum as double?,
    defaultField: identical(defaultField, acpUnset)
        ? this.defaultField
        : defaultField as double?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NumberPropertySchema &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.minimum, minimum) &&
          AcpJson.deepEquals(other.maximum, maximum) &&
          AcpJson.deepEquals(other.defaultField, defaultField) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(minimum),
    AcpJson.deepHash(maximum),
    AcpJson.deepHash(defaultField),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'NumberPropertySchema(title: $title, description: $description, minimum: $minimum, maximum: $maximum, defaultField: $defaultField, meta: $meta)';
}

/// An option presented to the user when requesting permission.
final class PermissionOption {
  const PermissionOption({
    required this.optionId,
    required this.name,
    required this.kind,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PermissionOption.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PermissionOption _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PermissionOption(
    optionId: AcpJson.readRequired<PermissionOptionId>(
      map,
      'optionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    kind: AcpJson.readRequired<PermissionOptionKind>(
      map,
      'kind',
      PermissionOptionKind.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'optionId',
    'name',
    'kind',
    '_meta',
  };

  /// Identifier for this permission option. MUST be unique within the request.
  final PermissionOptionId optionId;

  /// Human-readable label for this choice, shown to the user as plain text.
  final String name;

  /// What selecting this option means. Clients can also use it to choose how to display the option.
  final PermissionOptionKind kind;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'optionId': optionId,
    'name': name,
    'kind': kind.toJson(),
    if (meta != null) '_meta': meta!,
  };

  PermissionOption copyWith({
    PermissionOptionId? optionId,
    String? name,
    PermissionOptionKind? kind,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PermissionOption(
    optionId: optionId ?? this.optionId,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PermissionOption &&
          AcpJson.deepEquals(other.optionId, optionId) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.kind, kind) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(optionId),
    AcpJson.deepHash(name),
    AcpJson.deepHash(kind),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'PermissionOption(optionId: $optionId, name: $name, kind: $kind, meta: $meta)';
}

/// Unique identifier for a permission option.
typedef PermissionOptionId = String;

/// The type of permission option being presented to the user.
///
/// If the user selects a `reject_once` or `reject_always` option, the Agent MUST NOT
/// perform the requested operation. For `reject_always`, the Agent also remembers
/// the rejection for later operations within its scope.
extension type const PermissionOptionKind(String value) {
  factory PermissionOptionKind.fromJson(Object? json, [String path = r'$']) =>
      PermissionOptionKind(AcpJson.expectString(json, path));

  /// Allow this operation only this time.
  static const PermissionOptionKind allowOnce = PermissionOptionKind(
    'allow_once',
  );

  /// Allow this operation and remember the choice.
  static const PermissionOptionKind allowAlways = PermissionOptionKind(
    'allow_always',
  );

  /// Reject this operation only this time.
  static const PermissionOptionKind rejectOnce = PermissionOptionKind(
    'reject_once',
  );

  /// Reject this operation and remember the choice.
  static const PermissionOptionKind rejectAlways = PermissionOptionKind(
    'reject_always',
  );

  /// All specification-defined values for [PermissionOptionKind].
  static const List<PermissionOptionKind> values = <PermissionOptionKind>[
    allowOnce,
    allowAlways,
    rejectOnce,
    rejectAlways,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// A single entry in the execution plan.
///
/// Represents a task or goal that the assistant intends to accomplish
/// as part of fulfilling the user's request.
/// See protocol docs: [Plan Entries](https://agentclientprotocol.com/protocol/v2/agent-plan#plan-entries)
final class PlanEntry {
  const PlanEntry({
    required this.content,
    required this.priority,
    required this.status,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PlanEntry.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PlanEntry _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PlanEntry(
    content: AcpJson.readRequired<String>(
      map,
      'content',
      AcpJson.expectString,
      parentPath: path,
    ),
    priority: AcpJson.readRequired<PlanEntryPriority>(
      map,
      'priority',
      PlanEntryPriority.fromJson,
      parentPath: path,
    ),
    status: AcpJson.readRequired<PlanEntryStatus>(
      map,
      'status',
      PlanEntryStatus.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'content',
    'priority',
    'status',
    '_meta',
  };

  /// Human-readable description of what this task aims to accomplish.
  /// May contain Markdown.
  final String content;

  /// The relative importance of this task.
  /// Used to indicate which tasks are most critical to the overall goal.
  final PlanEntryPriority priority;

  /// Current execution status of this task.
  final PlanEntryStatus status;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'content': content,
    'priority': priority.toJson(),
    'status': status.toJson(),
    if (meta != null) '_meta': meta!,
  };

  PlanEntry copyWith({
    String? content,
    PlanEntryPriority? priority,
    PlanEntryStatus? status,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PlanEntry(
    content: content ?? this.content,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanEntry &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.priority, priority) &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(content),
    AcpJson.deepHash(priority),
    AcpJson.deepHash(status),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'PlanEntry(content: $content, priority: $priority, status: $status, meta: $meta)';
}

/// Priority levels for plan entries.
///
/// Used to indicate the relative importance or urgency of different
/// tasks in the execution plan.
/// See protocol docs: [Plan Entries](https://agentclientprotocol.com/protocol/v2/agent-plan#plan-entries)
extension type const PlanEntryPriority(String value) {
  factory PlanEntryPriority.fromJson(Object? json, [String path = r'$']) =>
      PlanEntryPriority(AcpJson.expectString(json, path));

  /// High priority task. Critical to the overall goal.
  static const PlanEntryPriority high = PlanEntryPriority('high');

  /// Medium priority task. Important but not critical.
  static const PlanEntryPriority medium = PlanEntryPriority('medium');

  /// Low priority task. Nice to have but not essential.
  static const PlanEntryPriority low = PlanEntryPriority('low');

  /// All specification-defined values for [PlanEntryPriority].
  static const List<PlanEntryPriority> values = <PlanEntryPriority>[
    high,
    medium,
    low,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Status of a plan entry in the execution flow.
///
/// Tracks the lifecycle of each task from planning through completion.
/// See protocol docs: [Plan Entries](https://agentclientprotocol.com/protocol/v2/agent-plan#plan-entries)
extension type const PlanEntryStatus(String value) {
  factory PlanEntryStatus.fromJson(Object? json, [String path = r'$']) =>
      PlanEntryStatus(AcpJson.expectString(json, path));

  /// The task has not started yet.
  static const PlanEntryStatus pending = PlanEntryStatus('pending');

  /// The task is currently being worked on.
  static const PlanEntryStatus inProgress = PlanEntryStatus('in_progress');

  /// The task has been successfully completed.
  static const PlanEntryStatus completed = PlanEntryStatus('completed');

  /// The task was cancelled before it completed.
  static const PlanEntryStatus cancelled = PlanEntryStatus('cancelled');

  /// All specification-defined values for [PlanEntryStatus].
  static const List<PlanEntryStatus> values = <PlanEntryStatus>[
    pending,
    inProgress,
    completed,
    cancelled,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Unique identifier for a plan within a session.
typedef PlanId = String;

/// A plan represented as structured entries.
final class PlanItems {
  const PlanItems({
    required this.planId,
    required this.entries,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PlanItems.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PlanItems _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PlanItems(
    planId: AcpJson.readRequired<PlanId>(
      map,
      'planId',
      AcpJson.expectString,
      parentPath: path,
    ),
    entries: AcpJson.readRequired<List<PlanEntry>>(
      map,
      'entries',
      (v, p) => AcpJson.expectList<PlanEntry>(
        v,
        PlanEntry.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'planId', 'entries', '_meta'};

  /// The plan ID to update.
  final PlanId planId;

  /// The list of tasks to be accomplished.
  ///
  /// The Agent MUST send all entries with their current status.
  /// The Client MUST replace the checklist with this `planId` on each update.
  final List<PlanEntry> entries;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'planId': planId,
    'entries': entries.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  PlanItems copyWith({
    PlanId? planId,
    List<PlanEntry>? entries,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PlanItems(
    planId: planId ?? this.planId,
    entries: entries ?? this.entries,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanItems &&
          AcpJson.deepEquals(other.planId, planId) &&
          AcpJson.deepEquals(other.entries, entries) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(planId),
    AcpJson.deepHash(entries),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'PlanItems(planId: $planId, entries: $entries, meta: $meta)';
}

/// A plan represented as Markdown.
final class PlanMarkdown {
  const PlanMarkdown({
    required this.planId,
    required this.content,
    this.path,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PlanMarkdown.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PlanMarkdown _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PlanMarkdown(
    planId: AcpJson.readRequired<PlanId>(
      map,
      'planId',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readRequired<String>(
      map,
      'content',
      AcpJson.expectString,
      parentPath: path,
    ),
    path: AcpJson.readOptional<AbsolutePath>(
      map,
      'path',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'planId',
    'content',
    'path',
    '_meta',
  };

  /// The plan ID to update.
  final PlanId planId;

  /// The complete plan as Markdown, not just the text that changed.
  final String content;

  /// The absolute path of the file that holds this plan.
  ///
  /// Omitted and `null` both mean the plan has no file. A supplied path MUST
  /// be absolute. `content` is the plan to display whether or not `path` is set.
  /// Clients can use `path` to open the file.
  final AbsolutePath? path;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'planId': planId,
    'content': content,
    if (path != null) 'path': path!,
    if (meta != null) '_meta': meta!,
  };

  PlanMarkdown copyWith({
    PlanId? planId,
    String? content,
    Object? path = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PlanMarkdown(
    planId: planId ?? this.planId,
    content: content ?? this.content,
    path: identical(path, acpUnset) ? this.path : path as AbsolutePath?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanMarkdown &&
          AcpJson.deepEquals(other.planId, planId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.path, path) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(planId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(path),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'PlanMarkdown(planId: $planId, content: $content, path: $path, meta: $meta)';
}

/// Removal notice for a plan identified by ID.
final class PlanRemoved {
  const PlanRemoved({
    required this.planId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PlanRemoved.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PlanRemoved _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PlanRemoved(
    planId: AcpJson.readRequired<PlanId>(
      map,
      'planId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'planId', '_meta'};

  /// The plan ID to remove. Clients MUST ignore a removal for an unknown ID.
  final PlanId planId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'planId': planId,
    if (meta != null) '_meta': meta!,
  };

  PlanRemoved copyWith({
    PlanId? planId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PlanRemoved(
    planId: planId ?? this.planId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanRemoved &&
          AcpJson.deepEquals(other.planId, planId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(planId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'PlanRemoved(planId: $planId, meta: $meta)';
}

/// A content update for a plan identified by ID.
final class PlanUpdate {
  const PlanUpdate({
    required this.plan,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PlanUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PlanUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PlanUpdate(
    plan: AcpJson.readRequired<PlanUpdateContent>(
      map,
      'plan',
      PlanUpdateContent.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'plan', '_meta'};

  /// Replaces the whole plan with this `planId`, even if its `type` changes.
  final PlanUpdateContent plan;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'plan': plan.toJson(),
    if (meta != null) '_meta': meta!,
  };

  PlanUpdate copyWith({
    PlanUpdateContent? plan,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PlanUpdate(
    plan: plan ?? this.plan,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanUpdate &&
          AcpJson.deepEquals(other.plan, plan) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(plan),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'PlanUpdate(plan: $plan, meta: $meta)';
}

/// Updated content for a plan.
sealed class PlanUpdateContent {
  const PlanUpdateContent();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory PlanUpdateContent.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'items':
        return PlanUpdateContentItems.fromJson(map, path);
      case 'markdown':
        return PlanUpdateContentMarkdown.fromJson(map, path);
      default:
        return PlanUpdateContentUnknown.fromJson(map, path);
    }
  }
}

/// Structured plan entries.
final class PlanUpdateContentItems extends PlanUpdateContent {
  const PlanUpdateContentItems(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory PlanUpdateContentItems.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return PlanUpdateContentItems(
      PlanItems._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final PlanItems value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'items';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'items',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanUpdateContentItems &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'PlanUpdateContentItems(value: $value, extra: $extra)';
}

/// The complete plan as Markdown.
final class PlanUpdateContentMarkdown extends PlanUpdateContent {
  const PlanUpdateContentMarkdown(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory PlanUpdateContentMarkdown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return PlanUpdateContentMarkdown(
      PlanMarkdown._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final PlanMarkdown value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'markdown';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'markdown',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanUpdateContentMarkdown &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'PlanUpdateContentMarkdown(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [PlanUpdateContent] variants.
final class PlanUpdateContentUnknown extends PlanUpdateContent {
  const PlanUpdateContentUnknown({this.discriminator, required this.rawJson});

  factory PlanUpdateContentUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return PlanUpdateContentUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanUpdateContentUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'PlanUpdateContentUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Capabilities for audio content in prompt requests.
///
/// Supplying `{}` means the Agent supports audio content in prompts.
final class PromptAudioCapabilities {
  const PromptAudioCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptAudioCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static PromptAudioCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptAudioCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  PromptAudioCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptAudioCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptAudioCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'PromptAudioCapabilities(meta: $meta)';
}

/// Prompt capabilities supported by the Agent in `session/prompt` requests.
///
/// Baseline Agent functionality requires support for `text`
/// and `resource_link` content blocks in prompt requests.
///
/// Other content types need one of these capabilities.
/// Capabilities for different types of content in prompt requests.
///
/// Indicates which content types beyond the baseline (text and resource links)
/// the Agent can process.
///
/// See protocol docs: [Session Prompt Capabilities](https://agentclientprotocol.com/protocol/v2/initialization#session-prompt-capabilities)
final class PromptCapabilities {
  const PromptCapabilities({
    this.image,
    this.audio,
    this.embeddedContext,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PromptCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptCapabilities(
    image: AcpJson.readOptional<PromptImageCapabilities>(
      map,
      'image',
      PromptImageCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    audio: AcpJson.readOptional<PromptAudioCapabilities>(
      map,
      'audio',
      PromptAudioCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    embeddedContext: AcpJson.readOptional<PromptEmbeddedContextCapabilities>(
      map,
      'embeddedContext',
      PromptEmbeddedContextCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'image',
    'audio',
    'embeddedContext',
    '_meta',
  };

  /// Agent supports `image` content blocks.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports image content in prompts.
  final PromptImageCapabilities? image;

  /// Agent supports `audio` content blocks.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports audio content in prompts.
  final PromptAudioCapabilities? audio;

  /// Agent supports embedded context in `session/prompt` requests.
  ///
  /// When enabled, the Client is allowed to include `resource` content blocks
  /// in prompt requests for pieces of context that are referenced in the message.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports embedded context in prompts.
  final PromptEmbeddedContextCapabilities? embeddedContext;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (image != null) 'image': image!.toJson(),
    if (audio != null) 'audio': audio!.toJson(),
    if (embeddedContext != null) 'embeddedContext': embeddedContext!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  PromptCapabilities copyWith({
    Object? image = acpUnset,
    Object? audio = acpUnset,
    Object? embeddedContext = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptCapabilities(
    image: identical(image, acpUnset)
        ? this.image
        : image as PromptImageCapabilities?,
    audio: identical(audio, acpUnset)
        ? this.audio
        : audio as PromptAudioCapabilities?,
    embeddedContext: identical(embeddedContext, acpUnset)
        ? this.embeddedContext
        : embeddedContext as PromptEmbeddedContextCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptCapabilities &&
          AcpJson.deepEquals(other.image, image) &&
          AcpJson.deepEquals(other.audio, audio) &&
          AcpJson.deepEquals(other.embeddedContext, embeddedContext) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(image),
    AcpJson.deepHash(audio),
    AcpJson.deepHash(embeddedContext),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'PromptCapabilities(image: $image, audio: $audio, embeddedContext: $embeddedContext, meta: $meta)';
}

/// Capabilities for embedded context in prompt requests.
///
/// Supplying `{}` means the Agent supports embedded context in prompts.
final class PromptEmbeddedContextCapabilities {
  const PromptEmbeddedContextCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptEmbeddedContextCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static PromptEmbeddedContextCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptEmbeddedContextCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  PromptEmbeddedContextCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptEmbeddedContextCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptEmbeddedContextCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'PromptEmbeddedContextCapabilities(meta: $meta)';
}

/// Capabilities for image content in prompt requests.
///
/// Supplying `{}` means the Agent supports image content in prompts.
final class PromptImageCapabilities {
  const PromptImageCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptImageCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static PromptImageCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptImageCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  PromptImageCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptImageCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptImageCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'PromptImageCapabilities(meta: $meta)';
}

/// Request parameters for sending a user prompt to the Agent.
///
/// Contains the user's message and any additional context.
///
/// See protocol docs: [User Message](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#1-user-message)
final class PromptRequest {
  const PromptRequest({
    required this.sessionId,
    required this.prompt,
    this.idempotencyKey,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PromptRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    prompt: AcpJson.readRequired<List<ContentBlock>>(
      map,
      'prompt',
      (v, p) =>
          AcpJson.expectList<ContentBlock>(v, ContentBlock.fromJson, path: p),
      parentPath: path,
    ),
    idempotencyKey: AcpJson.readOptional<IdempotencyKey>(
      map,
      'idempotencyKey',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'prompt',
    'idempotencyKey',
    '_meta',
  };

  /// The ID of the session to send this user message to
  final SessionId sessionId;

  /// The blocks of content that compose the user's message.
  ///
  /// As a baseline, the Agent MUST support `text` and `resource_link` content blocks,
  /// while other variants are optionally enabled via `PromptCapabilities`.
  ///
  /// The Client MUST adapt its interface according to `PromptCapabilities`.
  ///
  /// The Client MAY include referenced pieces of context as either
  /// `resource` or `resource_link` content blocks.
  ///
  /// When available, `resource` is preferred
  /// as it avoids extra round-trips and allows the message to include
  /// pieces of context from sources the Agent might not have access to.
  ///
  /// Clients MUST NOT send an empty array. Agents MAY reject one with `-32602` without
  /// inserting it.
  final List<ContentBlock> prompt;

  /// Identifies one prompt submission within this session.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no key. The Agent then handles
  /// the prompt without duplicate detection.
  ///
  /// The Client generates the key and sends the same key on every attempt for the same
  /// submission. Agents that advertise `capabilities.session` MUST support the key.
  /// A retry of a recorded insertion returns the original `messageId` without inserting
  /// another message.
  ///
  /// The Agent MUST recognize the key for as long as it retains the message, including
  /// across connections and Agent restarts. For a live-only message, it MUST recognize
  /// the key while the session stays active on a connection. A retry with a forgotten
  /// key is a new submission, even immediately after reconnecting. If a duplicate
  /// would matter and the Client cannot rule it out, it SHOULD NOT retry automatically.
  ///
  /// When present, the value is an opaque, case-sensitive string of 1 to 255 characters.
  /// Agents MUST reject any other value with `-32602` (Invalid params) and MUST NOT treat
  /// it as omitted.
  ///
  /// See protocol docs: [Retrying a prompt](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#retrying-a-prompt)
  final IdempotencyKey? idempotencyKey;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'prompt': prompt.map<Object?>((item) => item.toJson()).toList(),
    if (idempotencyKey != null) 'idempotencyKey': idempotencyKey!,
    if (meta != null) '_meta': meta!,
  };

  PromptRequest copyWith({
    SessionId? sessionId,
    List<ContentBlock>? prompt,
    Object? idempotencyKey = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptRequest(
    sessionId: sessionId ?? this.sessionId,
    prompt: prompt ?? this.prompt,
    idempotencyKey: identical(idempotencyKey, acpUnset)
        ? this.idempotencyKey
        : idempotencyKey as IdempotencyKey?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.prompt, prompt) &&
          AcpJson.deepEquals(other.idempotencyKey, idempotencyKey) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(prompt),
    AcpJson.deepHash(idempotencyKey),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'PromptRequest(sessionId: $sessionId, prompt: $prompt, idempotencyKey: $idempotencyKey, meta: $meta)';
}

/// Response acknowledging that a user prompt was inserted into the ACP conversation.
///
/// This response does not indicate that the prompt was merely received or held, nor that the
/// Agent has finished processing it.
/// Processing and completion are reported through `state_update` session updates.
///
/// Insertion is the logical addition of a user message with a message ID and a position
/// relative to other messages in the ACP conversation.
///
/// See protocol docs: [Prompt Accepted](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#2-prompt-accepted)
final class PromptResponse {
  const PromptResponse({
    required this.messageId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PromptResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptResponse(
    messageId: AcpJson.readRequired<MessageId>(
      map,
      'messageId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'messageId', '_meta'};

  /// Identifies the user message inserted into the ACP conversation.
  ///
  /// Required and non-null. Omission and explicit `null` are both invalid.
  ///
  /// The corresponding user-message session update carries this same identifier and may arrive
  /// before or after this response. Agents MUST echo the message during the live session, but are
  /// not required to retain it. If retained and replayed, the message keeps this identifier.
  final MessageId messageId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'messageId': messageId,
    if (meta != null) '_meta': meta!,
  };

  PromptResponse copyWith({
    MessageId? messageId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptResponse(
    messageId: messageId ?? this.messageId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptResponse &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'PromptResponse(messageId: $messageId, meta: $meta)';
}

/// Protocol version identifier.
///
/// This version is only bumped for breaking changes.
/// Non-breaking changes should be introduced via capabilities.
typedef ProtocolVersion = int;

/// Marks the end of the history replay requested by `session/resume`.
///
/// The Agent MUST send this exactly once on a session for each `session/resume` request
/// with a `replayFrom` cursor, after the last replayed update for that session
/// and before the response, even for an empty replay. After receiving the
/// request, the Agent MUST hold live updates for the session during replay.
/// If the session is already active on the connection, a live update the Agent
/// sent earlier can still arrive after the Client sends the request. The marker
/// signals the end of the requested replay, not its start. A full replay covers
/// all the history the Agent retained for that session.
///
/// The Agent MUST NOT send it when `replayFrom` is omitted or `null`, or when
/// it cannot finish the replay. A replay that ends without it and without a
/// successful response is truncated.
///
/// See protocol docs: [Replay Complete](https://agentclientprotocol.com/protocol/v2/session-setup#replay-complete)
final class ReplayComplete {
  const ReplayComplete({this.meta, this.extra = const <String, Object?>{}});

  factory ReplayComplete.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ReplayComplete _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ReplayComplete(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ReplayComplete copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ReplayComplete(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReplayComplete &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ReplayComplete(meta: $meta)';
}

/// Inclusive cursor describing where replayed session history begins.
///
/// Replay includes the position identified by the cursor.
sealed class ReplayFrom {
  const ReplayFrom();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory ReplayFrom.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'start':
        return ReplayFromStartVariant.fromJson(map, path);
      default:
        return ReplayFromUnknown.fromJson(map, path);
    }
  }
}

/// Replay all retained conversation history from its first replayable entry.
final class ReplayFromStartVariant extends ReplayFrom {
  const ReplayFromStartVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ReplayFromStartVariant.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ReplayFromStartVariant(
      ReplayFromStart._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final ReplayFromStart value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'start';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'start',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReplayFromStartVariant &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ReplayFromStartVariant(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [ReplayFrom] variants.
final class ReplayFromUnknown extends ReplayFrom {
  const ReplayFromUnknown({this.discriminator, required this.rawJson});

  factory ReplayFromUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return ReplayFromUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReplayFromUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'ReplayFromUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Inclusive replay cursor requesting replay from the start of retained conversation history.
final class ReplayFromStart {
  const ReplayFromStart({this.meta, this.extra = const <String, Object?>{}});

  factory ReplayFromStart.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ReplayFromStart _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ReplayFromStart(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ReplayFromStart copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ReplayFromStart(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReplayFromStart &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ReplayFromStart(meta: $meta)';
}

/// A string or integer that identifies a JSON-RPC request.
///
/// The receiver MUST return the same ID in its response. Each side chooses
/// IDs independently, so the same ID can be in use in both directions. A
/// sender MUST NOT reuse an ID while a request with that ID is awaiting a response.
///
/// A sender MUST NOT use `null` as a request ID. Notifications omit `id`.
/// If a message includes both `method` and `id: null`, the receiver MUST
/// respond with `-32600` (Invalid request) and `id: null`.
sealed class RequestId {
  const RequestId();

  Object? toJson();

  factory RequestId.fromJson(Object? json, [String path = r'$']) {
    if (json is int) {
      return RequestIdInt(json);
    }
    if (json is double && json.isFinite && json == json.truncateToDouble()) {
      return RequestIdInt(json.toInt());
    }
    if (json is String) {
      return RequestIdString(json);
    }
    return RequestIdUnknown(json);
  }
}

/// A numeric request ID.
final class RequestIdInt extends RequestId {
  const RequestIdInt(this.value);

  final int value;

  @override
  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestIdInt && AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'RequestIdInt($value)';
}

/// A string request ID.
final class RequestIdString extends RequestId {
  const RequestIdString(this.value);

  final String value;

  @override
  Object? toJson() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestIdString && AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'RequestIdString($value)';
}

/// Forward-compatible fallback for unrecognized [RequestId] values.
final class RequestIdUnknown extends RequestId {
  const RequestIdUnknown(this.rawJson);

  final Object? rawJson;

  @override
  Object? toJson() => rawJson;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestIdUnknown && AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'RequestIdUnknown($rawJson)';
}

/// The outcome of a permission request.
sealed class RequestPermissionOutcome {
  const RequestPermissionOutcome();

  /// Discriminator wire value (`outcome`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory RequestPermissionOutcome.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['outcome'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'cancelled':
        return RequestPermissionOutcomeCancelled.fromJson(map, path);
      case 'selected':
        return RequestPermissionOutcomeSelected.fromJson(map, path);
      default:
        return RequestPermissionOutcomeUnknown.fromJson(map, path);
    }
  }
}

/// The request was not approved and no option was selected: the session's work was
/// cancelled, the user dismissed the prompt, or the Client declined it by policy.
/// Agents MUST NOT proceed with the operation.
///
/// The Client answers a request the Agent cancels with `$/cancel_request` with
/// this outcome. After sending `session/cancel`, the Client MAY also send it
/// without waiting for `$/cancel_request`, for a request it knows belongs to the
/// cancelled foreground work.
///
/// See protocol docs: [Cancellation](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#cancellation)
final class RequestPermissionOutcomeCancelled extends RequestPermissionOutcome {
  const RequestPermissionOutcomeCancelled(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory RequestPermissionOutcomeCancelled.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return RequestPermissionOutcomeCancelled(
      CancelledPermissionOutcome._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'outcome'};

  final CancelledPermissionOutcome value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'cancelled';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'outcome': 'cancelled',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionOutcomeCancelled &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'RequestPermissionOutcomeCancelled(value: $value, extra: $extra)';
}

/// The user selected an option. Selection is not approval by itself.
///
/// The Agent MUST match `optionId` against the options it offered in this request.
/// For `reject_once` or `reject_always`, the Agent MUST NOT perform the requested
/// operation. If no option matches or the Agent does not understand its `kind`,
/// the Agent MUST NOT treat the response as approval.
final class RequestPermissionOutcomeSelected extends RequestPermissionOutcome {
  const RequestPermissionOutcomeSelected(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory RequestPermissionOutcomeSelected.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return RequestPermissionOutcomeSelected(
      SelectedPermissionOutcome._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'outcome'};

  final SelectedPermissionOutcome value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'selected';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'outcome': 'selected',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionOutcomeSelected &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'RequestPermissionOutcomeSelected(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [RequestPermissionOutcome] variants.
final class RequestPermissionOutcomeUnknown extends RequestPermissionOutcome {
  const RequestPermissionOutcomeUnknown({
    this.discriminator,
    required this.rawJson,
  });

  factory RequestPermissionOutcomeUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['outcome'];
    return RequestPermissionOutcomeUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionOutcomeUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'RequestPermissionOutcomeUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Request for user permission to proceed with an operation.
///
/// Sent when the Agent needs authorization before performing a sensitive operation.
///
/// See protocol docs: [Requesting Permission](https://agentclientprotocol.com/protocol/v2/tool-calls#requesting-permission)
final class RequestPermissionRequest {
  const RequestPermissionRequest({
    required this.sessionId,
    required this.title,
    this.description,
    this.subject,
    required this.options,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory RequestPermissionRequest.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static RequestPermissionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => RequestPermissionRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    title: AcpJson.readRequired<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    subject: AcpJson.readOptional<RequestPermissionSubject>(
      map,
      'subject',
      RequestPermissionSubject.fromJson,
      parentPath: path,
      defaultOnError: false,
    ),
    options: AcpJson.readRequired<List<PermissionOption>>(
      map,
      'options',
      (v, p) => AcpJson.expectList<PermissionOption>(
        v,
        PermissionOption.fromJson,
        path: p,
      ),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'title',
    'description',
    'subject',
    'options',
    '_meta',
  };

  /// The session ID for this request.
  final SessionId sessionId;

  /// Human-readable title shown with the permission prompt, in plain text.
  ///
  /// This title is specific to the permission prompt and does not update any
  /// subject's displayed title.
  final String title;

  /// Optional human-readable explanation of why permission is needed.
  /// May contain Markdown.
  ///
  /// This text is specific to the permission prompt and does not update any
  /// subject's displayed content. Omitted and `null` are equivalent and mean no separate
  /// permission description was provided.
  final String? description;

  /// Optional structured context about the operation requiring permission.
  ///
  /// Omitted and `null` are equivalent and mean no structured subject was provided.
  final RequestPermissionSubject? subject;

  /// Available permission options for the user to choose from.
  /// Must contain at least one option.
  final List<PermissionOption> options;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'title': title,
    if (description != null) 'description': description!,
    if (subject != null) 'subject': subject!.toJson(),
    'options': options.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  RequestPermissionRequest copyWith({
    SessionId? sessionId,
    String? title,
    Object? description = acpUnset,
    Object? subject = acpUnset,
    List<PermissionOption>? options,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => RequestPermissionRequest(
    sessionId: sessionId ?? this.sessionId,
    title: title ?? this.title,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    subject: identical(subject, acpUnset)
        ? this.subject
        : subject as RequestPermissionSubject?,
    options: options ?? this.options,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.subject, subject) &&
          AcpJson.deepEquals(other.options, options) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(subject),
    AcpJson.deepHash(options),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'RequestPermissionRequest(sessionId: $sessionId, title: $title, description: $description, subject: $subject, options: $options, meta: $meta)';
}

/// Response to a permission request.
final class RequestPermissionResponse {
  const RequestPermissionResponse({
    required this.outcome,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory RequestPermissionResponse.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static RequestPermissionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => RequestPermissionResponse(
    outcome: AcpJson.readRequired<RequestPermissionOutcome>(
      map,
      'outcome',
      RequestPermissionOutcome.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'outcome', '_meta'};

  /// The user's decision on the permission request.
  final RequestPermissionOutcome outcome;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'outcome': outcome.toJson(),
    if (meta != null) '_meta': meta!,
  };

  RequestPermissionResponse copyWith({
    RequestPermissionOutcome? outcome,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => RequestPermissionResponse(
    outcome: outcome ?? this.outcome,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionResponse &&
          AcpJson.deepEquals(other.outcome, outcome) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(outcome),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'RequestPermissionResponse(outcome: $outcome, meta: $meta)';
}

/// The operation requiring permission.
sealed class RequestPermissionSubject {
  const RequestPermissionSubject();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory RequestPermissionSubject.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'tool_call':
        return RequestPermissionSubjectToolCall.fromJson(map, path);
      case 'command':
        return RequestPermissionSubjectCommand.fromJson(map, path);
      default:
        return RequestPermissionSubjectUnknown.fromJson(map, path);
    }
  }
}

/// Permission is requested before executing a tool call.
final class RequestPermissionSubjectToolCall extends RequestPermissionSubject {
  const RequestPermissionSubjectToolCall(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory RequestPermissionSubjectToolCall.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return RequestPermissionSubjectToolCall(
      ToolCallPermissionSubject._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final ToolCallPermissionSubject value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'tool_call';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'tool_call',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionSubjectToolCall &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'RequestPermissionSubjectToolCall(value: $value, extra: $extra)';
}

/// Permission is requested before running a command.
final class RequestPermissionSubjectCommand extends RequestPermissionSubject {
  const RequestPermissionSubjectCommand(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory RequestPermissionSubjectCommand.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return RequestPermissionSubjectCommand(
      CommandPermissionSubject._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final CommandPermissionSubject value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'command';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'command',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionSubjectCommand &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'RequestPermissionSubjectCommand(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [RequestPermissionSubject] variants.
final class RequestPermissionSubjectUnknown extends RequestPermissionSubject {
  const RequestPermissionSubjectUnknown({
    this.discriminator,
    required this.rawJson,
  });

  factory RequestPermissionSubjectUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return RequestPermissionSubjectUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionSubjectUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'RequestPermissionSubjectUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// The foreground workflow as a whole is blocked on user action.
///
/// Agents SHOULD report this state when foreground work cannot progress without
/// user action. Pending permissions or elicitations alone do not imply this
/// state if other foreground work can progress, or if the requests belong only
/// to independent background activity. Once reported, Agents MUST report
/// `running` when progress resumes, or `idle` if the work ends without resuming.
/// Responding to one request does not itself imply `running`.
final class RequiresActionStateUpdate {
  const RequiresActionStateUpdate({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory RequiresActionStateUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static RequiresActionStateUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => RequiresActionStateUpdate(
    background: AcpJson.readOptional<List<BackgroundWork>>(
      map,
      'background',
      (v, p) => AcpJson.expectList<BackgroundWork>(
        v,
        BackgroundWork.fromJson,
        path: p,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'background', '_meta'};

  /// Work running independently of foreground work, as a complete snapshot.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting
  /// background work, not that nothing is running. `[]` means no background work is
  /// running. An Agent that reports background work MUST include it on every state
  /// update for the session.
  ///
  /// See protocol docs: [Background Work](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#background-work)
  final List<BackgroundWork>? background;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  RequiresActionStateUpdate copyWith({
    Object? background = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => RequiresActionStateUpdate(
    background: identical(background, acpUnset)
        ? this.background
        : background as List<BackgroundWork>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequiresActionStateUpdate &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'RequiresActionStateUpdate(background: $background, meta: $meta)';
}

/// A link to a resource that the receiver may be able to read, included in a prompt or tool call result.
final class ResourceLink {
  const ResourceLink({
    required this.name,
    required this.uri,
    this.title,
    this.description,
    this.icons,
    this.mimeType,
    this.size,
    this.annotations,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ResourceLink.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ResourceLink _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ResourceLink(
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    uri: AcpJson.readRequired<String>(
      map,
      'uri',
      AcpJson.expectString,
      parentPath: path,
    ),
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    icons: AcpJson.readOptional<List<Icon>>(
      map,
      'icons',
      (v, p) => AcpJson.expectList<Icon>(
        v,
        Icon.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    mimeType: AcpJson.readOptional<MediaType>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    size: AcpJson.readOptional<int>(
      map,
      'size',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'name',
    'uri',
    'title',
    'description',
    'icons',
    'mimeType',
    'size',
    'annotations',
    '_meta',
  };

  /// Human-readable name shown for the linked resource, in plain text.
  final String name;

  /// URI associated with this resource or media payload.
  final String uri;

  /// Optional plain-text display title for the resource, intended for end users.
  ///
  /// Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Optional human-readable description shown with the link. It describes the resource
  /// contents in plain text.
  ///
  /// Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// Optional set of sized icons that the Client can display in a user interface.
  ///
  /// Omitted and `null` are equivalent and mean no icons are provided.
  final List<Icon>? icons;

  /// MIME type describing the encoded media payload.
  ///
  /// Omitted and `null` are equivalent and mean the MIME type is not specified.
  final MediaType? mimeType;

  /// Optional size of the linked resource in bytes, if known.
  ///
  /// Omitted and `null` are equivalent and mean the size is not known.
  final int? size;

  /// Optional annotations that help Clients decide how to display or route this content.
  ///
  /// Omitted and `null` are equivalent and mean no annotations are provided.
  final Annotations? annotations;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'name': name,
    'uri': uri,
    if (title != null) 'title': title!,
    if (description != null) 'description': description!,
    if (icons != null)
      'icons': icons!.map<Object?>((item) => item.toJson()).toList(),
    if (mimeType != null) 'mimeType': mimeType!,
    if (size != null) 'size': size!,
    if (annotations != null) 'annotations': annotations!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ResourceLink copyWith({
    String? name,
    String? uri,
    Object? title = acpUnset,
    Object? description = acpUnset,
    Object? icons = acpUnset,
    Object? mimeType = acpUnset,
    Object? size = acpUnset,
    Object? annotations = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ResourceLink(
    name: name ?? this.name,
    uri: uri ?? this.uri,
    title: identical(title, acpUnset) ? this.title : title as String?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    icons: identical(icons, acpUnset) ? this.icons : icons as List<Icon>?,
    mimeType: identical(mimeType, acpUnset)
        ? this.mimeType
        : mimeType as MediaType?,
    size: identical(size, acpUnset) ? this.size : size as int?,
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResourceLink &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.uri, uri) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.icons, icons) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.size, size) &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(name),
    AcpJson.deepHash(uri),
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(icons),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(size),
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ResourceLink(name: $name, uri: $uri, title: $title, description: $description, icons: $icons, mimeType: $mimeType, size: $size, annotations: $annotations, meta: $meta)';
}

/// Request parameters for resuming an existing session.
///
/// Resumes an existing session and optionally replays retained conversation
/// history according to `replayFrom`.
final class ResumeSessionRequest {
  const ResumeSessionRequest({
    required this.sessionId,
    required this.cwd,
    this.additionalDirectories = const <AbsolutePath>[],
    this.mcpServers = const <McpServer>[],
    this.replayFrom,
    this.systemPrompt,
    this.configOptions = const <InitialSessionConfigOption>[],
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ResumeSessionRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ResumeSessionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ResumeSessionRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    cwd: AcpJson.readRequired<AbsolutePath>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<AbsolutePath>>(
      map,
      'additionalDirectories',
      (v, p) =>
          AcpJson.expectList<AbsolutePath>(v, AcpJson.expectString, path: p),
      () => const <AbsolutePath>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    mcpServers: AcpJson.readWithDefault<List<McpServer>>(
      map,
      'mcpServers',
      (v, p) => AcpJson.expectList<McpServer>(v, McpServer.fromJson, path: p),
      () => const <McpServer>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    replayFrom: AcpJson.readOptional<ReplayFrom>(
      map,
      'replayFrom',
      ReplayFrom.fromJson,
      parentPath: path,
      defaultOnError: false,
    ),
    systemPrompt: AcpJson.readOptional<SystemPrompt>(
      map,
      'systemPrompt',
      SystemPrompt.fromJson,
      parentPath: path,
      defaultOnError: false,
    ),
    configOptions: AcpJson.readWithDefault<List<InitialSessionConfigOption>>(
      map,
      'configOptions',
      (v, p) => AcpJson.expectList<InitialSessionConfigOption>(
        v,
        InitialSessionConfigOption.fromJson,
        path: p,
      ),
      () => const <InitialSessionConfigOption>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'cwd',
    'additionalDirectories',
    'mcpServers',
    'replayFrom',
    'systemPrompt',
    'configOptions',
    '_meta',
  };

  /// The ID of the session to resume.
  final SessionId sessionId;

  /// The Client MUST send the absolute path to the session's working directory.
  /// The Agent MUST reject a relative path with `-32602` (Invalid params).
  ///
  /// The Agent MAY normalize paths before comparing them. If the absolute path
  /// refers to a different directory, the Agent MAY reject the request with `-32602`.
  final AbsolutePath cwd;

  /// Additional workspace roots to activate for this session. Each path MUST be absolute.
  ///
  /// When omitted or empty, no additional roots are activated. When non-empty,
  /// this is the complete resulting additional-root list for the resumed
  /// session. It MAY differ from any previously used or reported list as long as
  /// the request `cwd` matches the session's `cwd`.
  final List<AbsolutePath> additionalDirectories;

  /// List of MCP servers to connect to for this session.
  ///
  /// The complete set of Client-provided servers. Omitted and `[]` mean none. Agents SHOULD
  /// NOT restore servers from earlier requests.
  final List<McpServer> mcpServers;

  /// Inclusive cursor describing where conversation replay begins.
  ///
  /// Optional. Omitted and `null` are equivalent, and the Agent MUST NOT replay
  /// previous conversation history. Replay cursors are inclusive:
  /// replay includes the position identified by the cursor. Supplying
  /// `{ "type": "start" }` means the Agent MUST replay all retained
  /// conversation history before responding.
  ///
  /// Agents MUST reject unsupported cursor types or malformed cursor values
  /// with `-32602` (Invalid params), rather than substituting another cursor
  /// or resuming without replay.
  final ReplayFrom? replayFrom;

  /// System-level instructions for the resumed session.
  ///
  /// Optional. Omitted and `null` are equivalent. The Agent MAY then keep a
  /// system prompt it stored with the session or use its default instructions.
  /// Clients MUST only send this when the Agent advertises
  /// `session.systemPrompt`, and SHOULD send the same value they used when the
  /// session was created.
  final SystemPrompt? systemPrompt;

  /// Initial values for the resumed session's configuration options.
  ///
  /// Clients MUST NOT send `configOptions` unless the Agent advertises `session.options`.
  /// If a Client includes this field, it MUST send an array. Omit the field or
  /// send `[]` to keep the session's restored values.
  ///
  /// The Agent MUST reject the request with `-32602` (Invalid params) for a
  /// malformed entry, a duplicate `configId`, or a value `type` it does not support.
  /// These checks apply even when the `configId` is unknown.
  ///
  /// If the request passes these checks, the Agent applies the entries in order.
  /// It MUST ignore an entry if the `configId` is unknown, the option expects a
  /// different value type, or the option does not accept the value at that point.
  ///
  /// The Agent applies the entries to the restored configuration before it replays
  /// history for `replayFrom` and before it responds.
  ///
  /// The Agent MUST return the session's current option values in `configOptions`.
  /// It SHOULD NOT send `config_option_update` notifications for these entries on
  /// the requesting connection. If the session is active on other connections,
  /// the Agent SHOULD send `config_option_update` on those connections.
  final List<InitialSessionConfigOption> configOptions;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'cwd': cwd,
    'additionalDirectories': additionalDirectories,
    'mcpServers': mcpServers.map<Object?>((item) => item.toJson()).toList(),
    if (replayFrom != null) 'replayFrom': replayFrom!.toJson(),
    if (systemPrompt != null) 'systemPrompt': systemPrompt!.toJson(),
    'configOptions': configOptions
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  ResumeSessionRequest copyWith({
    SessionId? sessionId,
    AbsolutePath? cwd,
    List<AbsolutePath>? additionalDirectories,
    List<McpServer>? mcpServers,
    Object? replayFrom = acpUnset,
    Object? systemPrompt = acpUnset,
    List<InitialSessionConfigOption>? configOptions,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ResumeSessionRequest(
    sessionId: sessionId ?? this.sessionId,
    cwd: cwd ?? this.cwd,
    additionalDirectories: additionalDirectories ?? this.additionalDirectories,
    mcpServers: mcpServers ?? this.mcpServers,
    replayFrom: identical(replayFrom, acpUnset)
        ? this.replayFrom
        : replayFrom as ReplayFrom?,
    systemPrompt: identical(systemPrompt, acpUnset)
        ? this.systemPrompt
        : systemPrompt as SystemPrompt?,
    configOptions: configOptions ?? this.configOptions,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResumeSessionRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(
            other.additionalDirectories,
            additionalDirectories,
          ) &&
          AcpJson.deepEquals(other.mcpServers, mcpServers) &&
          AcpJson.deepEquals(other.replayFrom, replayFrom) &&
          AcpJson.deepEquals(other.systemPrompt, systemPrompt) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(mcpServers),
    AcpJson.deepHash(replayFrom),
    AcpJson.deepHash(systemPrompt),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ResumeSessionRequest(sessionId: $sessionId, cwd: $cwd, additionalDirectories: $additionalDirectories, mcpServers: $mcpServers, replayFrom: $replayFrom, systemPrompt: $systemPrompt, configOptions: $configOptions, meta: $meta)';
}

/// Response from resuming an existing session.
///
/// The Agent MUST send a current `state_update` after any requested history
/// replay and before this response, even without replay. The update reports
/// foreground state after resuming. The response alone does not imply `idle`.
///
/// See protocol docs: [Current-State Synchronization](https://agentclientprotocol.com/protocol/v2/session-setup#current-state-synchronization)
final class ResumeSessionResponse {
  const ResumeSessionResponse({
    this.configOptions,
    this.availableCommands,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ResumeSessionResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ResumeSessionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ResumeSessionResponse(
    configOptions: AcpJson.readOptional<List<SessionConfigOption>>(
      map,
      'configOptions',
      (v, p) => AcpJson.expectList<SessionConfigOption>(
        v,
        SessionConfigOption.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    availableCommands: AcpJson.readOptional<List<AvailableCommand>>(
      map,
      'availableCommands',
      (v, p) => AcpJson.expectList<AvailableCommand>(
        v,
        AvailableCommand.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'configOptions',
    'availableCommands',
    '_meta',
  };

  /// Current session configuration options.
  ///
  /// Optional. Omitted or empty means no config options are advertised.
  /// Senders MUST use an array, not `null`.
  /// Later `config_option_update` notifications replace this list.
  final List<SessionConfigOption>? configOptions;

  /// Current commands the Agent can execute in this session.
  ///
  /// Optional. Omitted or empty means no initial commands are advertised.
  /// Senders MUST use an array, not `null`.
  /// Later `available_commands_update` notifications replace this list.
  final List<AvailableCommand>? availableCommands;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (configOptions != null)
      'configOptions': configOptions!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (availableCommands != null)
      'availableCommands': availableCommands!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  ResumeSessionResponse copyWith({
    Object? configOptions = acpUnset,
    Object? availableCommands = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ResumeSessionResponse(
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as List<SessionConfigOption>?,
    availableCommands: identical(availableCommands, acpUnset)
        ? this.availableCommands
        : availableCommands as List<AvailableCommand>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResumeSessionResponse &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.availableCommands, availableCommands) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(availableCommands),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ResumeSessionResponse(configOptions: $configOptions, availableCommands: $availableCommands, meta: $meta)';
}

/// The sender or recipient of messages and data in a conversation.
extension type const Role(String value) {
  factory Role.fromJson(Object? json, [String path = r'$']) =>
      Role(AcpJson.expectString(json, path));

  /// The assistant side of a conversation.
  static const Role assistant = Role('assistant');

  /// The user side of a conversation.
  static const Role user = Role('user');

  /// All specification-defined values for [Role].
  static const List<Role> values = <Role>[assistant, user];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Foreground work is in progress.
final class RunningStateUpdate {
  const RunningStateUpdate({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory RunningStateUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static RunningStateUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => RunningStateUpdate(
    background: AcpJson.readOptional<List<BackgroundWork>>(
      map,
      'background',
      (v, p) => AcpJson.expectList<BackgroundWork>(
        v,
        BackgroundWork.fromJson,
        path: p,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'background', '_meta'};

  /// Work running independently of foreground work, as a complete snapshot.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting
  /// background work, not that nothing is running. `[]` means no background work is
  /// running. An Agent that reports background work MUST include it on every state
  /// update for the session.
  ///
  /// See protocol docs: [Background Work](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#background-work)
  final List<BackgroundWork>? background;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  RunningStateUpdate copyWith({
    Object? background = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => RunningStateUpdate(
    background: identical(background, acpUnset)
        ? this.background
        : background as List<BackgroundWork>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RunningStateUpdate &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'RunningStateUpdate(background: $background, meta: $meta)';
}

/// Identifies the option the user chose, whether it allows or rejects the operation.
final class SelectedPermissionOutcome {
  const SelectedPermissionOutcome({
    required this.optionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SelectedPermissionOutcome.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SelectedPermissionOutcome _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SelectedPermissionOutcome(
    optionId: AcpJson.readRequired<PermissionOptionId>(
      map,
      'optionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'optionId', '_meta'};

  /// The ID of the option the user selected from this request's `options`.
  final PermissionOptionId optionId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'optionId': optionId,
    if (meta != null) '_meta': meta!,
  };

  SelectedPermissionOutcome copyWith({
    PermissionOptionId? optionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SelectedPermissionOutcome(
    optionId: optionId ?? this.optionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SelectedPermissionOutcome &&
          AcpJson.deepEquals(other.optionId, optionId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(optionId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SelectedPermissionOutcome(optionId: $optionId, meta: $meta)';
}

/// Capabilities for additional session directories support.
///
/// Supplying `{}` means the Agent supports the `additionalDirectories` field on
/// supported session lifecycle requests. Agents MAY return
/// `SessionInfo.additionalDirectories` in `session/list` to report the
/// complete ordered additional-root list associated with a listed session.
final class SessionAdditionalDirectoriesCapabilities {
  const SessionAdditionalDirectoriesCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionAdditionalDirectoriesCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionAdditionalDirectoriesCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionAdditionalDirectoriesCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionAdditionalDirectoriesCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionAdditionalDirectoriesCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionAdditionalDirectoriesCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionAdditionalDirectoriesCapabilities(meta: $meta)';
}

/// Capability to cancel work in a subagent session without ending that session.
///
/// Supplying `{}` advertises support. An omitted or `null` `cancel` does not.
final class SessionCancelCapabilities {
  const SessionCancelCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionCancelCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionCancelCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionCancelCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionCancelCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionCancelCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionCancelCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionCancelCapabilities(meta: $meta)';
}

/// Session capabilities supported by the Agent.
///
/// Supplying `{}` means the Agent supports the baseline session methods:
/// `session/new`, `session/list`, `session/resume`, `session/close`,
/// `session/prompt`, `session/cancel`, and `session/update`.
///
/// Agents that support sessions MAY support additional session methods,
/// prompt content types, and MCP transports by specifying additional
/// capabilities.
///
/// See protocol docs: [Session Capabilities](https://agentclientprotocol.com/protocol/v2/initialization#session-capabilities)
final class SessionCapabilities {
  const SessionCapabilities({
    this.prompt,
    this.mcp,
    this.delete,
    this.additionalDirectories,
    this.systemPrompt,
    this.options,
    this.title,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionCapabilities(
    prompt: AcpJson.readOptional<PromptCapabilities>(
      map,
      'prompt',
      PromptCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    mcp: AcpJson.readOptional<McpCapabilities>(
      map,
      'mcp',
      McpCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    delete: AcpJson.readOptional<SessionDeleteCapabilities>(
      map,
      'delete',
      SessionDeleteCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    additionalDirectories:
        AcpJson.readOptional<SessionAdditionalDirectoriesCapabilities>(
          map,
          'additionalDirectories',
          SessionAdditionalDirectoriesCapabilities.fromJson,
          parentPath: path,
          defaultOnError: true,
        ),
    systemPrompt: AcpJson.readOptional<SessionSystemPromptCapabilities>(
      map,
      'systemPrompt',
      SessionSystemPromptCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    options: AcpJson.readOptional<SessionOptionsCapabilities>(
      map,
      'options',
      SessionOptionsCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    title: AcpJson.readOptional<SessionTitleCapabilities>(
      map,
      'title',
      SessionTitleCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'prompt',
    'mcp',
    'delete',
    'additionalDirectories',
    'systemPrompt',
    'options',
    'title',
    '_meta',
  };

  /// Prompt capabilities supported by the Agent in `session/prompt` requests.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise any
  /// prompt extensions beyond the baseline text and resource-link content
  /// required by `session/prompt`.
  final PromptCapabilities? prompt;

  /// MCP capabilities supported by the Agent for session lifecycle requests.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise MCP
  /// server transport support for sessions.
  final McpCapabilities? mcp;

  /// Whether the Agent supports `session/delete`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports deleting sessions from `session/list`.
  final SessionDeleteCapabilities? delete;

  /// Whether the Agent supports `additionalDirectories` on supported session lifecycle requests.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports `additionalDirectories` on
  /// supported session lifecycle requests.
  ///
  /// Agents MAY return `SessionInfo.additionalDirectories` to report the
  /// complete ordered additional-root list associated with a listed session.
  final SessionAdditionalDirectoriesCapabilities? additionalDirectories;

  /// Whether the Agent supports `systemPrompt` on session lifecycle requests.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports `systemPrompt` in `append` mode.
  final SessionSystemPromptCapabilities? systemPrompt;

  /// Whether the Agent supports `session/options`.
  ///
  /// Optional. Omitted or `null` both mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports `session/options` and accepts initial
  /// config option values on session setup requests.
  final SessionOptionsCapabilities? options;

  /// Whether the Agent supports `session/set_title`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means Clients can set session titles.
  ///
  /// Agents report titles through `session/list` and `session_info_update` whether or not
  /// they advertise this capability.
  final SessionTitleCapabilities? title;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (prompt != null) 'prompt': prompt!.toJson(),
    if (mcp != null) 'mcp': mcp!.toJson(),
    if (delete != null) 'delete': delete!.toJson(),
    if (additionalDirectories != null)
      'additionalDirectories': additionalDirectories!.toJson(),
    if (systemPrompt != null) 'systemPrompt': systemPrompt!.toJson(),
    if (options != null) 'options': options!.toJson(),
    if (title != null) 'title': title!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SessionCapabilities copyWith({
    Object? prompt = acpUnset,
    Object? mcp = acpUnset,
    Object? delete = acpUnset,
    Object? additionalDirectories = acpUnset,
    Object? systemPrompt = acpUnset,
    Object? options = acpUnset,
    Object? title = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionCapabilities(
    prompt: identical(prompt, acpUnset)
        ? this.prompt
        : prompt as PromptCapabilities?,
    mcp: identical(mcp, acpUnset) ? this.mcp : mcp as McpCapabilities?,
    delete: identical(delete, acpUnset)
        ? this.delete
        : delete as SessionDeleteCapabilities?,
    additionalDirectories: identical(additionalDirectories, acpUnset)
        ? this.additionalDirectories
        : additionalDirectories as SessionAdditionalDirectoriesCapabilities?,
    systemPrompt: identical(systemPrompt, acpUnset)
        ? this.systemPrompt
        : systemPrompt as SessionSystemPromptCapabilities?,
    options: identical(options, acpUnset)
        ? this.options
        : options as SessionOptionsCapabilities?,
    title: identical(title, acpUnset)
        ? this.title
        : title as SessionTitleCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionCapabilities &&
          AcpJson.deepEquals(other.prompt, prompt) &&
          AcpJson.deepEquals(other.mcp, mcp) &&
          AcpJson.deepEquals(other.delete, delete) &&
          AcpJson.deepEquals(
            other.additionalDirectories,
            additionalDirectories,
          ) &&
          AcpJson.deepEquals(other.systemPrompt, systemPrompt) &&
          AcpJson.deepEquals(other.options, options) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(prompt),
    AcpJson.deepHash(mcp),
    AcpJson.deepHash(delete),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(systemPrompt),
    AcpJson.deepHash(options),
    AcpJson.deepHash(title),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionCapabilities(prompt: $prompt, mcp: $mcp, delete: $delete, additionalDirectories: $additionalDirectories, systemPrompt: $systemPrompt, options: $options, title: $title, meta: $meta)';
}

/// A boolean on/off toggle session configuration option payload.
final class SessionConfigBoolean {
  const SessionConfigBoolean({
    required this.currentValue,
    this.extra = const <String, Object?>{},
  });

  factory SessionConfigBoolean.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionConfigBoolean _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionConfigBoolean(
    currentValue: AcpJson.readRequired<bool>(
      map,
      'currentValue',
      AcpJson.expectBool,
      parentPath: path,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'currentValue'};

  /// The current value of the boolean option.
  final bool currentValue;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'currentValue': currentValue,
  };

  SessionConfigBoolean copyWith({
    bool? currentValue,
    Map<String, Object?>? extra,
  }) => SessionConfigBoolean(
    currentValue: currentValue ?? this.currentValue,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigBoolean &&
          AcpJson.deepEquals(other.currentValue, currentValue) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(currentValue), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionConfigBoolean(currentValue: $currentValue)';
}

/// Unique identifier for a session configuration option value group.
typedef SessionConfigGroupId = String;

/// Unique identifier for a session configuration option.
typedef SessionConfigId = String;

/// A session configuration option selector and its current state.
sealed class SessionConfigOption {
  const SessionConfigOption();

  /// Identifier for the configuration option. MUST be unique within `configOptions`.
  SessionConfigId get configId;

  /// Human-readable label the Client can display for the option, in plain text.
  String get name;

  /// Optional description for the Client to display to the user.
  /// May contain Markdown.
  ///
  /// Omitted and `null` are equivalent and mean no description is provided.
  String? get description;

  /// Optional semantic category for this option (UX only).
  ///
  /// Omitted and `null` are equivalent and mean no category is provided.
  SessionConfigOptionCategory? get category;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  Map<String, Object?>? get meta;

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory SessionConfigOption.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'select':
        return SessionConfigOptionSelect.fromJson(map, path);
      case 'boolean':
        return SessionConfigOptionBoolean.fromJson(map, path);
      default:
        return SessionConfigOptionUnknown.fromJson(map, path);
    }
  }
}

/// Single-value selector (dropdown).
final class SessionConfigOptionSelect extends SessionConfigOption {
  const SessionConfigOptionSelect({
    required this.configId,
    required this.name,
    this.description,
    this.category,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory SessionConfigOptionSelect.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionConfigOptionSelect(
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      name: AcpJson.readRequired<String>(
        map,
        'name',
        AcpJson.expectString,
        parentPath: path,
      ),
      description: AcpJson.readOptional<String>(
        map,
        'description',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      category: AcpJson.readOptional<SessionConfigOptionCategory>(
        map,
        'category',
        SessionConfigOptionCategory.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: SessionConfigSelect._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'type',
    'configId',
    'name',
    'description',
    'category',
    '_meta',
  };

  @override
  final SessionConfigId configId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final SessionConfigOptionCategory? category;
  @override
  final Map<String, Object?>? meta;
  final SessionConfigSelect value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'select';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'configId': configId,
    'name': name,
    if (description != null) 'description': description!,
    if (category != null) 'category': category!.toJson(),
    if (meta != null) '_meta': meta!,
    'type': 'select',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigOptionSelect &&
          AcpJson.deepEquals(other.configId, configId) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.category, category) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(configId),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(category),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigOptionSelect(configId: $configId, name: $name, description: $description, category: $category, meta: $meta, value: $value, extra: $extra)';
}

/// Boolean on/off toggle.
final class SessionConfigOptionBoolean extends SessionConfigOption {
  const SessionConfigOptionBoolean({
    required this.configId,
    required this.name,
    this.description,
    this.category,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory SessionConfigOptionBoolean.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionConfigOptionBoolean(
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      name: AcpJson.readRequired<String>(
        map,
        'name',
        AcpJson.expectString,
        parentPath: path,
      ),
      description: AcpJson.readOptional<String>(
        map,
        'description',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      category: AcpJson.readOptional<SessionConfigOptionCategory>(
        map,
        'category',
        SessionConfigOptionCategory.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: SessionConfigBoolean._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{
    'type',
    'configId',
    'name',
    'description',
    'category',
    '_meta',
  };

  @override
  final SessionConfigId configId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final SessionConfigOptionCategory? category;
  @override
  final Map<String, Object?>? meta;
  final SessionConfigBoolean value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'boolean';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'configId': configId,
    'name': name,
    if (description != null) 'description': description!,
    if (category != null) 'category': category!.toJson(),
    if (meta != null) '_meta': meta!,
    'type': 'boolean',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigOptionBoolean &&
          AcpJson.deepEquals(other.configId, configId) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.category, category) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(configId),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(category),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigOptionBoolean(configId: $configId, name: $name, description: $description, category: $category, meta: $meta, value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [SessionConfigOption] variants.
final class SessionConfigOptionUnknown extends SessionConfigOption {
  const SessionConfigOptionUnknown({
    required this.configId,
    required this.name,
    this.description,
    this.category,
    this.meta,
    this.discriminator,
    required this.rawJson,
  });

  factory SessionConfigOptionUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return SessionConfigOptionUnknown(
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      name: AcpJson.readRequired<String>(
        map,
        'name',
        AcpJson.expectString,
        parentPath: path,
      ),
      description: AcpJson.readOptional<String>(
        map,
        'description',
        AcpJson.expectString,
        parentPath: path,
        defaultOnError: true,
      ),
      category: AcpJson.readOptional<SessionConfigOptionCategory>(
        map,
        'category',
        SessionConfigOptionCategory.fromJson,
        parentPath: path,
        defaultOnError: true,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final SessionConfigId configId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final SessionConfigOptionCategory? category;
  @override
  final Map<String, Object?>? meta;
  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigOptionUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'SessionConfigOptionUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Semantic category for a session configuration option.
///
/// This is intended to help Clients distinguish broadly common selectors (e.g. model selector vs
/// session mode selector vs thought/reasoning level) for UX purposes (keyboard shortcuts, icons,
/// placement). It MUST NOT be required for correctness. Clients MUST handle missing or unknown
/// categories gracefully.
///
/// Category names beginning with `_` are free for custom use, like other ACP extension methods.
/// Category names that do not begin with `_` are reserved for the ACP spec.
extension type const SessionConfigOptionCategory(String value) {
  factory SessionConfigOptionCategory.fromJson(
    Object? json, [
    String path = r'$',
  ]) => SessionConfigOptionCategory(AcpJson.expectString(json, path));

  /// Session mode selector.
  static const SessionConfigOptionCategory mode = SessionConfigOptionCategory(
    'mode',
  );

  /// Model selector.
  static const SessionConfigOptionCategory model = SessionConfigOptionCategory(
    'model',
  );

  /// Model-related configuration parameter.
  static const SessionConfigOptionCategory modelConfig =
      SessionConfigOptionCategory('model_config');

  /// Response speed selector, such as a fast mode toggle.
  static const SessionConfigOptionCategory speed = SessionConfigOptionCategory(
    'speed',
  );

  /// Thought/reasoning level selector.
  static const SessionConfigOptionCategory thoughtLevel =
      SessionConfigOptionCategory('thought_level');

  /// All specification-defined values for [SessionConfigOptionCategory].
  static const List<SessionConfigOptionCategory> values =
      <SessionConfigOptionCategory>[
        mode,
        model,
        modelConfig,
        speed,
        thoughtLevel,
      ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// A single-value selector (dropdown) session configuration option payload.
final class SessionConfigSelect {
  const SessionConfigSelect({
    required this.currentValue,
    required this.options,
    this.extra = const <String, Object?>{},
  });

  factory SessionConfigSelect.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionConfigSelect _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionConfigSelect(
    currentValue: AcpJson.readRequired<SessionConfigValueId>(
      map,
      'currentValue',
      AcpJson.expectString,
      parentPath: path,
    ),
    options: AcpJson.readRequired<SessionConfigSelectOptions>(
      map,
      'options',
      SessionConfigSelectOptions.fromJson,
      parentPath: path,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'currentValue', 'options'};

  /// The currently selected value. MUST be one of the `value`s in `options`.
  final SessionConfigValueId currentValue;

  /// The set of selectable options. MUST contain at least one value, and each `value` MUST be
  /// unique within the option, including across groups.
  final SessionConfigSelectOptions options;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'currentValue': currentValue,
    'options': options.toJson(),
  };

  SessionConfigSelect copyWith({
    SessionConfigValueId? currentValue,
    SessionConfigSelectOptions? options,
    Map<String, Object?>? extra,
  }) => SessionConfigSelect(
    currentValue: currentValue ?? this.currentValue,
    options: options ?? this.options,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigSelect &&
          AcpJson.deepEquals(other.currentValue, currentValue) &&
          AcpJson.deepEquals(other.options, options) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(currentValue),
    AcpJson.deepHash(options),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigSelect(currentValue: $currentValue, options: $options)';
}

/// A group of possible values for a session configuration option.
final class SessionConfigSelectGroup {
  const SessionConfigSelectGroup({
    required this.groupId,
    required this.name,
    required this.options,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionConfigSelectGroup.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionConfigSelectGroup _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionConfigSelectGroup(
    groupId: AcpJson.readRequired<SessionConfigGroupId>(
      map,
      'groupId',
      AcpJson.expectString,
      parentPath: path,
    ),
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    options: AcpJson.readRequired<List<SessionConfigSelectOption>>(
      map,
      'options',
      (v, p) => AcpJson.expectList<SessionConfigSelectOption>(
        v,
        SessionConfigSelectOption.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'groupId',
    'name',
    'options',
    '_meta',
  };

  /// Identifier for this group. MUST be unique within the option.
  final SessionConfigGroupId groupId;

  /// Human-readable label the Client can display as a plain-text group header.
  final String name;

  /// The set of option values in this group. MUST contain at least one value.
  final List<SessionConfigSelectOption> options;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'groupId': groupId,
    'name': name,
    'options': options.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  SessionConfigSelectGroup copyWith({
    SessionConfigGroupId? groupId,
    String? name,
    List<SessionConfigSelectOption>? options,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionConfigSelectGroup(
    groupId: groupId ?? this.groupId,
    name: name ?? this.name,
    options: options ?? this.options,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigSelectGroup &&
          AcpJson.deepEquals(other.groupId, groupId) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.options, options) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(groupId),
    AcpJson.deepHash(name),
    AcpJson.deepHash(options),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigSelectGroup(groupId: $groupId, name: $name, options: $options, meta: $meta)';
}

/// A possible value for a session configuration option.
final class SessionConfigSelectOption {
  const SessionConfigSelectOption({
    required this.value,
    required this.name,
    this.description,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionConfigSelectOption.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionConfigSelectOption _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionConfigSelectOption(
    value: AcpJson.readRequired<SessionConfigValueId>(
      map,
      'value',
      AcpJson.expectString,
      parentPath: path,
    ),
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'value',
    'name',
    'description',
    '_meta',
  };

  /// Unique identifier for this option value.
  final SessionConfigValueId value;

  /// Human-readable label the Client can display for this option value, in plain text.
  final String name;

  /// Optional description for this option value.
  /// May contain Markdown.
  ///
  /// Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'value': value,
    'name': name,
    if (description != null) 'description': description!,
    if (meta != null) '_meta': meta!,
  };

  SessionConfigSelectOption copyWith({
    SessionConfigValueId? value,
    String? name,
    Object? description = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionConfigSelectOption(
    value: value ?? this.value,
    name: name ?? this.name,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigSelectOption &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(value),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigSelectOption(value: $value, name: $name, description: $description, meta: $meta)';
}

/// Possible values for a session configuration option.
sealed class SessionConfigSelectOptions {
  const SessionConfigSelectOptions();

  Object? toJson();

  factory SessionConfigSelectOptions.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    if (json is List) {
      try {
        return SessionConfigSelectOptionsUngrouped.fromJson(json, path);
      } on AcpFormatException {
        // Try next list variant.
      }
    }
    if (json is List) {
      try {
        return SessionConfigSelectOptionsGrouped.fromJson(json, path);
      } on AcpFormatException {
        // Try next list variant.
      }
    }
    return SessionConfigSelectOptionsUnknown(json);
  }
}

/// A flat list of options with no grouping.
final class SessionConfigSelectOptionsUngrouped
    extends SessionConfigSelectOptions {
  const SessionConfigSelectOptionsUngrouped(this.value);

  factory SessionConfigSelectOptionsUngrouped.fromJson(
    Object? json, [
    String path = r'$',
  ]) => SessionConfigSelectOptionsUngrouped(
    AcpJson.expectList<SessionConfigSelectOption>(
      json,
      (item, p) => SessionConfigSelectOption.fromJson(item, p),
      path: path,
    ),
  );

  final List<SessionConfigSelectOption> value;

  @override
  List<Object?> toJson() =>
      value.map<Object?>((item) => item.toJson()).toList();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigSelectOptionsUngrouped &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'SessionConfigSelectOptionsUngrouped($value)';
}

/// A list of options grouped under headers.
final class SessionConfigSelectOptionsGrouped
    extends SessionConfigSelectOptions {
  const SessionConfigSelectOptionsGrouped(this.value);

  factory SessionConfigSelectOptionsGrouped.fromJson(
    Object? json, [
    String path = r'$',
  ]) => SessionConfigSelectOptionsGrouped(
    AcpJson.expectList<SessionConfigSelectGroup>(
      json,
      (item, p) => SessionConfigSelectGroup.fromJson(item, p),
      path: path,
    ),
  );

  final List<SessionConfigSelectGroup> value;

  @override
  List<Object?> toJson() =>
      value.map<Object?>((item) => item.toJson()).toList();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigSelectOptionsGrouped &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => AcpJson.deepHash(value);

  @override
  String toString() => 'SessionConfigSelectOptionsGrouped($value)';
}

/// Forward-compatible fallback for unrecognized [SessionConfigSelectOptions] values.
final class SessionConfigSelectOptionsUnknown
    extends SessionConfigSelectOptions {
  const SessionConfigSelectOptionsUnknown(this.rawJson);

  final Object? rawJson;

  @override
  Object? toJson() => rawJson;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigSelectOptionsUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'SessionConfigSelectOptionsUnknown($rawJson)';
}

/// Unique identifier for a session configuration option value.
typedef SessionConfigValueId = String;

/// Capabilities for the `session/delete` method.
///
/// Supplying `{}` means the Agent supports deleting sessions from `session/list`.
final class SessionDeleteCapabilities {
  const SessionDeleteCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionDeleteCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionDeleteCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionDeleteCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionDeleteCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionDeleteCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionDeleteCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionDeleteCapabilities(meta: $meta)';
}

/// A unique identifier for a conversation session between a Client and Agent.
///
/// Each session has its own context, conversation history, and state, so one
/// Agent can run several independent sessions.
///
/// See protocol docs: [Session ID](https://agentclientprotocol.com/protocol/v2/session-setup#session-id)
typedef SessionId = String;

/// Information about a session returned by session/list
final class SessionInfo {
  const SessionInfo({
    required this.sessionId,
    required this.cwd,
    this.additionalDirectories = const <AbsolutePath>[],
    this.title,
    this.updatedAt,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionInfo.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionInfo _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionInfo(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    cwd: AcpJson.readRequired<AbsolutePath>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<AbsolutePath>>(
      map,
      'additionalDirectories',
      (v, p) =>
          AcpJson.expectList<AbsolutePath>(v, AcpJson.expectString, path: p),
      () => const <AbsolutePath>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    updatedAt: AcpJson.readOptional<String>(
      map,
      'updatedAt',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'cwd',
    'additionalDirectories',
    'title',
    'updatedAt',
    '_meta',
  };

  /// Unique identifier for the session
  final SessionId sessionId;

  /// The working directory for this session. Must be an absolute path.
  final AbsolutePath cwd;

  /// Additional workspace roots reported for this session. Each path MUST be absolute.
  ///
  /// When present, this is the complete ordered additional-root list reported
  /// by the Agent. Omitted and empty values are equivalent: the response
  /// reports no additional roots.
  final List<AbsolutePath> additionalDirectories;

  /// Human-readable title for the session, in plain text.
  ///
  /// Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// RFC 3339 timestamp of last activity.
  ///
  /// Omitted and `null` are equivalent and mean the last activity time is not reported.
  final String? updatedAt;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'cwd': cwd,
    'additionalDirectories': additionalDirectories,
    if (title != null) 'title': title!,
    if (updatedAt != null) 'updatedAt': updatedAt!,
    if (meta != null) '_meta': meta!,
  };

  SessionInfo copyWith({
    SessionId? sessionId,
    AbsolutePath? cwd,
    List<AbsolutePath>? additionalDirectories,
    Object? title = acpUnset,
    Object? updatedAt = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionInfo(
    sessionId: sessionId ?? this.sessionId,
    cwd: cwd ?? this.cwd,
    additionalDirectories: additionalDirectories ?? this.additionalDirectories,
    title: identical(title, acpUnset) ? this.title : title as String?,
    updatedAt: identical(updatedAt, acpUnset)
        ? this.updatedAt
        : updatedAt as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionInfo &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(
            other.additionalDirectories,
            additionalDirectories,
          ) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.updatedAt, updatedAt) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(title),
    AcpJson.deepHash(updatedAt),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionInfo(sessionId: $sessionId, cwd: $cwd, additionalDirectories: $additionalDirectories, title: $title, updatedAt: $updatedAt, meta: $meta)';
}

/// Update to session metadata. All fields are optional to support partial updates.
///
/// Agents send this notification to update session information like title or custom metadata.
/// Clients can use it to keep session titles and state current.
///
/// Omitted fields leave the existing session info unchanged. `null` clears the
/// corresponding value. A concrete `_meta` object patches the stored metadata by
/// top-level key.
final class SessionInfoUpdate {
  const SessionInfoUpdate({
    this.title,
    this.updatedAt,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionInfoUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionInfoUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionInfoUpdate(
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    updatedAt: AcpJson.readOptional<String>(
      map,
      'updatedAt',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'title', 'updatedAt', '_meta'};

  /// Human-readable title for the session, in plain text. Set to `null` to clear.
  final String? title;

  /// RFC 3339 timestamp of last activity. Set to null to clear.
  final String? updatedAt;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (title != null) 'title': title!,
    if (updatedAt != null) 'updatedAt': updatedAt!,
    if (meta != null) '_meta': meta!,
  };

  SessionInfoUpdate copyWith({
    Object? title = acpUnset,
    Object? updatedAt = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionInfoUpdate(
    title: identical(title, acpUnset) ? this.title : title as String?,
    updatedAt: identical(updatedAt, acpUnset)
        ? this.updatedAt
        : updatedAt as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionInfoUpdate &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.updatedAt, updatedAt) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(title),
    AcpJson.deepHash(updatedAt),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionInfoUpdate(title: $title, updatedAt: $updatedAt, meta: $meta)';
}

/// An opaque cursor used to paginate `session/list` results.
typedef SessionListCursor = String;

/// An upsert for an inter-session message.
final class SessionMessage {
  const SessionMessage({
    required this.messageId,
    this.senderSessionId,
    this.recipientSessionId,
    this.senderMessageId,
    this.recipientMessageId,
    this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionMessage.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionMessage _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionMessage(
    messageId: AcpJson.readRequired<MessageId>(
      map,
      'messageId',
      AcpJson.expectString,
      parentPath: path,
    ),
    senderSessionId: AcpJson.readOptional<SessionId>(
      map,
      'senderSessionId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    recipientSessionId: AcpJson.readOptional<SessionId>(
      map,
      'recipientSessionId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    senderMessageId: AcpJson.readOptional<MessageId>(
      map,
      'senderMessageId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    recipientMessageId: AcpJson.readOptional<MessageId>(
      map,
      'recipientMessageId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    content: AcpJson.readOptional<List<ContentBlock>>(
      map,
      'content',
      (v, p) => AcpJson.expectList<ContentBlock>(
        v,
        ContentBlock.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'messageId',
    'senderSessionId',
    'recipientSessionId',
    'senderMessageId',
    'recipientMessageId',
    'content',
    '_meta',
  };

  /// Identifier of this message within the enclosing session's transcript.
  final MessageId messageId;

  /// The sending session.
  ///
  /// Omitted leaves the stored value unchanged. `null` clears it. A value replaces it.
  final SessionId? senderSessionId;

  /// The receiving session.
  ///
  /// Omitted leaves the stored value unchanged. `null` clears it. A value replaces it.
  final SessionId? recipientSessionId;

  /// On an incoming view, the `messageId` of the same message's outgoing view in the
  /// sender's transcript.
  ///
  /// Omitted leaves the stored value unchanged. `null` clears it. A value replaces it. It can arrive
  /// after the message starts streaming.
  final MessageId? senderMessageId;

  /// On an outgoing view, the `messageId` of the same message's incoming view in the
  /// recipient's transcript.
  ///
  /// Omitted leaves the stored value unchanged. `null` clears it. A value replaces it. It can arrive
  /// after the message starts streaming.
  final MessageId? recipientMessageId;

  /// Omitted leaves content unchanged. `null` clears it. A concrete array
  /// replaces the whole content collection.
  final List<ContentBlock>? content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'messageId': messageId,
    if (senderSessionId != null) 'senderSessionId': senderSessionId!,
    if (recipientSessionId != null) 'recipientSessionId': recipientSessionId!,
    if (senderMessageId != null) 'senderMessageId': senderMessageId!,
    if (recipientMessageId != null) 'recipientMessageId': recipientMessageId!,
    if (content != null)
      'content': content!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  SessionMessage copyWith({
    MessageId? messageId,
    Object? senderSessionId = acpUnset,
    Object? recipientSessionId = acpUnset,
    Object? senderMessageId = acpUnset,
    Object? recipientMessageId = acpUnset,
    Object? content = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionMessage(
    messageId: messageId ?? this.messageId,
    senderSessionId: identical(senderSessionId, acpUnset)
        ? this.senderSessionId
        : senderSessionId as SessionId?,
    recipientSessionId: identical(recipientSessionId, acpUnset)
        ? this.recipientSessionId
        : recipientSessionId as SessionId?,
    senderMessageId: identical(senderMessageId, acpUnset)
        ? this.senderMessageId
        : senderMessageId as MessageId?,
    recipientMessageId: identical(recipientMessageId, acpUnset)
        ? this.recipientMessageId
        : recipientMessageId as MessageId?,
    content: identical(content, acpUnset)
        ? this.content
        : content as List<ContentBlock>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionMessage &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.senderSessionId, senderSessionId) &&
          AcpJson.deepEquals(other.recipientSessionId, recipientSessionId) &&
          AcpJson.deepEquals(other.senderMessageId, senderMessageId) &&
          AcpJson.deepEquals(other.recipientMessageId, recipientMessageId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(senderSessionId),
    AcpJson.deepHash(recipientSessionId),
    AcpJson.deepHash(senderMessageId),
    AcpJson.deepHash(recipientMessageId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionMessage(messageId: $messageId, senderSessionId: $senderSessionId, recipientSessionId: $recipientSessionId, senderMessageId: $senderMessageId, recipientMessageId: $recipientMessageId, content: $content, meta: $meta)';
}

/// A streamed content block of an inter-session message.
///
/// A chunk carries only content. The message's participants and references come from
/// `session_message` upserts, which can arrive before, between, or after its chunks.
final class SessionMessageChunk {
  const SessionMessageChunk({
    required this.messageId,
    required this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionMessageChunk.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionMessageChunk _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionMessageChunk(
    messageId: AcpJson.readRequired<MessageId>(
      map,
      'messageId',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readRequired<ContentBlock>(
      map,
      'content',
      ContentBlock.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'messageId',
    'content',
    '_meta',
  };

  /// Identifier of this message within the enclosing session's transcript.
  final MessageId messageId;

  /// A single content block appended to the message.
  final ContentBlock content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  /// This metadata is scoped to the chunk and does not patch stored metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'messageId': messageId,
    'content': content.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SessionMessageChunk copyWith({
    MessageId? messageId,
    ContentBlock? content,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionMessageChunk(
    messageId: messageId ?? this.messageId,
    content: content ?? this.content,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionMessageChunk &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionMessageChunk(messageId: $messageId, content: $content, meta: $meta)';
}

/// Data for the `-32002` (Resource not found) error when a session-scoped request names a
/// session that does not exist or is not active.
///
/// See protocol docs: [Unknown Sessions](https://agentclientprotocol.com/protocol/v2/error#unknown-sessions)
final class SessionNotFoundErrorData {
  const SessionNotFoundErrorData({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionNotFoundErrorData.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionNotFoundErrorData _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionNotFoundErrorData(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'sessionId', '_meta'};

  /// The session ID from the request.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  SessionNotFoundErrorData copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionNotFoundErrorData(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionNotFoundErrorData &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionNotFoundErrorData(sessionId: $sessionId, meta: $meta)';
}

/// Capabilities for the `session/options` method.
///
/// Supplying `{}` means the Agent supports `session/options` and accepts initial config
/// option values on session setup requests.
///
/// See protocol docs: [Checking support](https://agentclientprotocol.com/protocol/v2/session-config-options#checking-support)
final class SessionOptionsCapabilities {
  const SessionOptionsCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionOptionsCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionOptionsCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionOptionsCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionOptionsCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionOptionsCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionOptionsCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionOptionsCapabilities(meta: $meta)';
}

/// Request parameters for `session/options`, which returns the config options a session
/// would start with, without creating or resuming it.
///
/// Only available if the Agent supports the `session.options` capability.
///
/// When it answers `session/options`, the Agent MUST NOT create or resume a session, send
/// `session/update` notifications, add an entry to `session/list`, or change an existing
/// session. It SHOULD NOT connect to MCP servers. It MAY start a process to learn its
/// options, and the same rules apply to that process.
///
/// See protocol docs: [Querying options](https://agentclientprotocol.com/protocol/v2/session-config-options#querying-options)
final class SessionOptionsRequest {
  const SessionOptionsRequest({
    required this.cwd,
    this.additionalDirectories = const <AbsolutePath>[],
    this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionOptionsRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionOptionsRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionOptionsRequest(
    cwd: AcpJson.readRequired<AbsolutePath>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<AbsolutePath>>(
      map,
      'additionalDirectories',
      (v, p) =>
          AcpJson.expectList<AbsolutePath>(v, AcpJson.expectString, path: p),
      () => const <AbsolutePath>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    sessionId: AcpJson.readOptional<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'cwd',
    'additionalDirectories',
    'sessionId',
    '_meta',
  };

  /// The working directory the session would use. Must be an absolute path.
  final AbsolutePath cwd;

  /// Additional workspace roots the session would use alongside `cwd`.
  ///
  /// If a Client includes `additionalDirectories`, it MUST send an array of absolute
  /// paths. Omit the field or send `[]` to use `cwd` as the only workspace root.
  final List<AbsolutePath> additionalDirectories;

  /// The ID of an existing session.
  ///
  /// Optional. Omitted and `null` are equivalent and mean a new session.
  /// For an existing session, the Agent returns the options that `session/resume`
  /// would return for the same `cwd` and `additionalDirectories`. The same `cwd`
  /// rules apply.
  ///
  /// The Agent MUST NOT reject the request solely because the session isn't
  /// active on this connection. If the session does not exist, the Agent MUST
  /// respond with `-32002` (Resource not found).
  final SessionId? sessionId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'cwd': cwd,
    'additionalDirectories': additionalDirectories,
    if (sessionId != null) 'sessionId': sessionId!,
    if (meta != null) '_meta': meta!,
  };

  SessionOptionsRequest copyWith({
    AbsolutePath? cwd,
    List<AbsolutePath>? additionalDirectories,
    Object? sessionId = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionOptionsRequest(
    cwd: cwd ?? this.cwd,
    additionalDirectories: additionalDirectories ?? this.additionalDirectories,
    sessionId: identical(sessionId, acpUnset)
        ? this.sessionId
        : sessionId as SessionId?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionOptionsRequest &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(
            other.additionalDirectories,
            additionalDirectories,
          ) &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionOptionsRequest(cwd: $cwd, additionalDirectories: $additionalDirectories, sessionId: $sessionId, meta: $meta)';
}

/// Response from `session/options`.
///
/// The response is a snapshot. The options a session actually starts with are the ones
/// in the session setup response.
///
/// See protocol docs: [Querying options](https://agentclientprotocol.com/protocol/v2/session-config-options#querying-options)
final class SessionOptionsResponse {
  const SessionOptionsResponse({
    this.configOptions,
    this.availableCommands,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionOptionsResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionOptionsResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionOptionsResponse(
    configOptions: AcpJson.readOptional<List<SessionConfigOption>>(
      map,
      'configOptions',
      (v, p) => AcpJson.expectList<SessionConfigOption>(
        v,
        SessionConfigOption.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    availableCommands: AcpJson.readOptional<List<AvailableCommand>>(
      map,
      'availableCommands',
      (v, p) => AcpJson.expectList<AvailableCommand>(
        v,
        AvailableCommand.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'configOptions',
    'availableCommands',
    '_meta',
  };

  /// The config options the session would start with. They follow the same rules as
  /// `configOptions` in the `session/new` response.
  ///
  /// Optional. Omitted or empty means no config options are advertised.
  /// Senders MUST use an array, not `null`.
  final List<SessionConfigOption>? configOptions;

  /// Commands the Agent knows the session would have.
  ///
  /// Optional. Omitted or empty means no commands are advertised.
  /// Senders MUST use an array, not `null`.
  ///
  /// The list is advisory. Agents MAY return a partial list. Clients MUST use the
  /// commands from the `session/new` or `session/resume` response and later
  /// `available_commands_update` notifications for the session itself.
  final List<AvailableCommand>? availableCommands;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (configOptions != null)
      'configOptions': configOptions!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (availableCommands != null)
      'availableCommands': availableCommands!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  SessionOptionsResponse copyWith({
    Object? configOptions = acpUnset,
    Object? availableCommands = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionOptionsResponse(
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as List<SessionConfigOption>?,
    availableCommands: identical(availableCommands, acpUnset)
        ? this.availableCommands
        : availableCommands as List<AvailableCommand>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionOptionsResponse &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.availableCommands, availableCommands) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(availableCommands),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionOptionsResponse(configOptions: $configOptions, availableCommands: $availableCommands, meta: $meta)';
}

/// A display-only reference to a session the tool call operates on.
///
/// For example, a tool call that waits for several subagents can include
/// one reference for each child.
///
/// The Agent MUST use a session ID the Client already knows from session
/// setup or a `subagent_update` announcement, with one exception. A replayed
/// tool call can keep the recorded ID of an unavailable session.
///
/// A reference does not announce a session, establish ownership, or give
/// the Client control over it. It does not show whether the session received
/// or finished any work.
///
/// See protocol docs: [Sessions](https://agentclientprotocol.com/protocol/v2/tool-calls#sessions)
final class SessionReference {
  const SessionReference({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionReference.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionReference _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionReference(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'sessionId', '_meta'};

  /// The referenced session.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  SessionReference copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionReference(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionReference &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'SessionReference(sessionId: $sessionId, meta: $meta)';
}

/// Capabilities for Client-provided system prompts.
///
/// Supplying `{}` means the Agent supports `systemPrompt` on session lifecycle
/// requests in `append` mode.
final class SessionSystemPromptCapabilities {
  const SessionSystemPromptCapabilities({
    this.mode,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionSystemPromptCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionSystemPromptCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionSystemPromptCapabilities(
    mode: AcpJson.readOptional<SessionSystemPromptModeCapabilities>(
      map,
      'mode',
      SessionSystemPromptModeCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'mode', '_meta'};

  /// Delivery modes the Agent supports in addition to `append`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent supports only `append`.
  final SessionSystemPromptModeCapabilities? mode;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (mode != null) 'mode': mode!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SessionSystemPromptCapabilities copyWith({
    Object? mode = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionSystemPromptCapabilities(
    mode: identical(mode, acpUnset)
        ? this.mode
        : mode as SessionSystemPromptModeCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionSystemPromptCapabilities &&
          AcpJson.deepEquals(other.mode, mode) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(mode),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionSystemPromptCapabilities(mode: $mode, meta: $meta)';
}

/// System prompt delivery modes the Agent supports in addition to `append`.
///
/// `append` has no entry because every Agent advertising `session.systemPrompt`
/// supports it.
final class SessionSystemPromptModeCapabilities {
  const SessionSystemPromptModeCapabilities({
    this.overrideField,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionSystemPromptModeCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionSystemPromptModeCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionSystemPromptModeCapabilities(
    overrideField:
        AcpJson.readOptional<SessionSystemPromptOverrideCapabilities>(
          map,
          'override',
          SessionSystemPromptOverrideCapabilities.fromJson,
          parentPath: path,
          defaultOnError: true,
        ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'override', '_meta'};

  /// Whether the Agent supports `override` mode.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports replacing its built-in default
  /// instructions with the Client-provided system prompt.
  final SessionSystemPromptOverrideCapabilities? overrideField;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (overrideField != null) 'override': overrideField!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SessionSystemPromptModeCapabilities copyWith({
    Object? overrideField = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionSystemPromptModeCapabilities(
    overrideField: identical(overrideField, acpUnset)
        ? this.overrideField
        : overrideField as SessionSystemPromptOverrideCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionSystemPromptModeCapabilities &&
          AcpJson.deepEquals(other.overrideField, overrideField) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(overrideField),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionSystemPromptModeCapabilities(overrideField: $overrideField, meta: $meta)';
}

/// Capabilities for the `override` system prompt mode.
///
/// Supplying `{}` means the Agent supports replacing its built-in default
/// instructions with the Client-provided system prompt.
final class SessionSystemPromptOverrideCapabilities {
  const SessionSystemPromptOverrideCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionSystemPromptOverrideCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionSystemPromptOverrideCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionSystemPromptOverrideCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionSystemPromptOverrideCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionSystemPromptOverrideCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionSystemPromptOverrideCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionSystemPromptOverrideCapabilities(meta: $meta)';
}

/// Capabilities for the `session/set_title` method.
///
/// Supplying `{}` means Clients can set session titles.
///
/// See protocol docs: [Checking support](https://agentclientprotocol.com/protocol/v2/session-titles#checking-support)
final class SessionTitleCapabilities {
  const SessionTitleCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionTitleCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionTitleCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionTitleCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionTitleCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionTitleCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionTitleCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionTitleCapabilities(meta: $meta)';
}

/// Different types of updates that can be sent while a session exists.
///
/// These updates report messages, progress, and other session activity.
///
/// See protocol docs: [Agent Reports Output](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#3-agent-reports-output)
sealed class SessionUpdate {
  const SessionUpdate();

  /// Discriminator wire value (`sessionUpdate`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory SessionUpdate.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['sessionUpdate'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'user_message_chunk':
        return SessionUpdateUserMessageChunk.fromJson(map, path);
      case 'user_message':
        return SessionUpdateUserMessage.fromJson(map, path);
      case 'agent_message_chunk':
        return SessionUpdateAgentMessageChunk.fromJson(map, path);
      case 'agent_message':
        return SessionUpdateAgentMessage.fromJson(map, path);
      case 'agent_thought_chunk':
        return SessionUpdateAgentThoughtChunk.fromJson(map, path);
      case 'agent_thought':
        return SessionUpdateAgentThought.fromJson(map, path);
      case 'state_update':
        return SessionUpdateStateUpdate.fromJson(map, path);
      case 'tool_call_content_chunk':
        return SessionUpdateToolCallContentChunk.fromJson(map, path);
      case 'tool_call_update':
        return SessionUpdateToolCallUpdate.fromJson(map, path);
      case 'terminal_update':
        return SessionUpdateTerminalUpdate.fromJson(map, path);
      case 'terminal_output_chunk':
        return SessionUpdateTerminalOutputChunk.fromJson(map, path);
      case 'plan_update':
        return SessionUpdatePlanUpdate.fromJson(map, path);
      case 'plan_removed':
        return SessionUpdatePlanRemoved.fromJson(map, path);
      case 'available_commands_update':
        return SessionUpdateAvailableCommandsUpdate.fromJson(map, path);
      case 'config_option_update':
        return SessionUpdateConfigOptionUpdate.fromJson(map, path);
      case 'session_info_update':
        return SessionUpdateSessionInfoUpdate.fromJson(map, path);
      case 'usage_update':
        return SessionUpdateUsageUpdate.fromJson(map, path);
      case 'notice':
        return SessionUpdateNotice.fromJson(map, path);
      case 'compaction_update':
        return SessionUpdateCompactionUpdate.fromJson(map, path);
      case 'compaction_summary_chunk':
        return SessionUpdateCompactionSummaryChunk.fromJson(map, path);
      case 'replay_complete':
        return SessionUpdateReplayComplete.fromJson(map, path);
      case 'subagent_update':
        return SessionUpdateSubagentUpdate.fromJson(map, path);
      case 'session_message':
        return SessionUpdateSessionMessage.fromJson(map, path);
      case 'session_message_chunk':
        return SessionUpdateSessionMessageChunk.fromJson(map, path);
      default:
        return SessionUpdateUnknown.fromJson(map, path);
    }
  }
}

/// A chunk of the user's message being streamed.
final class SessionUpdateUserMessageChunk extends SessionUpdate {
  const SessionUpdateUserMessageChunk(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateUserMessageChunk.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateUserMessageChunk(
      ContentChunk._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final ContentChunk value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'user_message_chunk';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'user_message_chunk',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateUserMessageChunk &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateUserMessageChunk(value: $value, extra: $extra)';
}

/// A user message has been created or updated.
///
/// Agents can send this when they accept or replay a user message. When a
/// Client receives another `user_message` update with the same `messageId`,
/// fields in the new update patch the previous fields for that message.
final class SessionUpdateUserMessage extends SessionUpdate {
  const SessionUpdateUserMessage(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateUserMessage.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateUserMessage(
      UserMessage._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final UserMessage value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'user_message';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'user_message',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateUserMessage &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdateUserMessage(value: $value, extra: $extra)';
}

/// A chunk of the Agent's response being streamed.
final class SessionUpdateAgentMessageChunk extends SessionUpdate {
  const SessionUpdateAgentMessageChunk(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateAgentMessageChunk.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateAgentMessageChunk(
      ContentChunk._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final ContentChunk value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'agent_message_chunk';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'agent_message_chunk',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateAgentMessageChunk &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateAgentMessageChunk(value: $value, extra: $extra)';
}

/// An Agent message has been created or updated.
///
/// Agents can send this in addition to streamed chunks. When a Client
/// receives another `agent_message` update with the same `messageId`,
/// fields in the new update patch the previous fields for that message.
final class SessionUpdateAgentMessage extends SessionUpdate {
  const SessionUpdateAgentMessage(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateAgentMessage.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateAgentMessage(
      AgentMessage._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final AgentMessage value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'agent_message';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'agent_message',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateAgentMessage &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateAgentMessage(value: $value, extra: $extra)';
}

/// A chunk of the Agent's internal reasoning being streamed.
final class SessionUpdateAgentThoughtChunk extends SessionUpdate {
  const SessionUpdateAgentThoughtChunk(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateAgentThoughtChunk.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateAgentThoughtChunk(
      ContentChunk._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final ContentChunk value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'agent_thought_chunk';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'agent_thought_chunk',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateAgentThoughtChunk &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateAgentThoughtChunk(value: $value, extra: $extra)';
}

/// An Agent thought or reasoning message has been created or updated.
///
/// Agents can send this in addition to streamed chunks. When a Client
/// receives another `agent_thought` update with the same `messageId`,
/// fields in the new update patch the previous fields for that message.
final class SessionUpdateAgentThought extends SessionUpdate {
  const SessionUpdateAgentThought(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateAgentThought.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateAgentThought(
      AgentThought._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final AgentThought value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'agent_thought';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'agent_thought',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateAgentThought &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateAgentThought(value: $value, extra: $extra)';
}

/// A snapshot of the session's aggregate foreground activity.
final class SessionUpdateStateUpdate extends SessionUpdate {
  const SessionUpdateStateUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateStateUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final payloadMap = AcpJson.omitKeys(map, _delegatedOmitKeys);
    return SessionUpdateStateUpdate(StateUpdate.fromJson(payloadMap, path));
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final StateUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'state_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'state_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateStateUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdateStateUpdate(value: $value, extra: $extra)';
}

/// A chunk of tool-call content being streamed.
final class SessionUpdateToolCallContentChunk extends SessionUpdate {
  const SessionUpdateToolCallContentChunk(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateToolCallContentChunk.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateToolCallContentChunk(
      ToolCallContentChunk._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final ToolCallContentChunk value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'tool_call_content_chunk';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'tool_call_content_chunk',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateToolCallContentChunk &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateToolCallContentChunk(value: $value, extra: $extra)';
}

/// A tool call has been created or updated.
final class SessionUpdateToolCallUpdate extends SessionUpdate {
  const SessionUpdateToolCallUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateToolCallUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateToolCallUpdate(
      ToolCallUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final ToolCallUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'tool_call_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'tool_call_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateToolCallUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateToolCallUpdate(value: $value, extra: $extra)';
}

/// An Agent-owned terminal has been created or updated.
final class SessionUpdateTerminalUpdate extends SessionUpdate {
  const SessionUpdateTerminalUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateTerminalUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateTerminalUpdate(
      TerminalUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final TerminalUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'terminal_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'terminal_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateTerminalUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateTerminalUpdate(value: $value, extra: $extra)';
}

/// A chunk of bytes appended to an Agent-owned terminal's output.
final class SessionUpdateTerminalOutputChunk extends SessionUpdate {
  const SessionUpdateTerminalOutputChunk(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateTerminalOutputChunk.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateTerminalOutputChunk(
      TerminalOutputChunk._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final TerminalOutputChunk value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'terminal_output_chunk';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'terminal_output_chunk',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateTerminalOutputChunk &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateTerminalOutputChunk(value: $value, extra: $extra)';
}

/// A content update for a plan identified by ID.
/// See protocol docs: [Agent Plan](https://agentclientprotocol.com/protocol/v2/agent-plan)
final class SessionUpdatePlanUpdate extends SessionUpdate {
  const SessionUpdatePlanUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdatePlanUpdate.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdatePlanUpdate(
      PlanUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final PlanUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'plan_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'plan_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdatePlanUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdatePlanUpdate(value: $value, extra: $extra)';
}

/// Removal notice for a plan identified by ID.
final class SessionUpdatePlanRemoved extends SessionUpdate {
  const SessionUpdatePlanRemoved(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdatePlanRemoved.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdatePlanRemoved(
      PlanRemoved._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final PlanRemoved value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'plan_removed';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'plan_removed',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdatePlanRemoved &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdatePlanRemoved(value: $value, extra: $extra)';
}

/// Available commands are ready or have changed
final class SessionUpdateAvailableCommandsUpdate extends SessionUpdate {
  const SessionUpdateAvailableCommandsUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateAvailableCommandsUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateAvailableCommandsUpdate(
      AvailableCommandsUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final AvailableCommandsUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'available_commands_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'available_commands_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateAvailableCommandsUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateAvailableCommandsUpdate(value: $value, extra: $extra)';
}

/// Session configuration options have been updated.
final class SessionUpdateConfigOptionUpdate extends SessionUpdate {
  const SessionUpdateConfigOptionUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateConfigOptionUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateConfigOptionUpdate(
      ConfigOptionUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final ConfigOptionUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'config_option_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'config_option_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateConfigOptionUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateConfigOptionUpdate(value: $value, extra: $extra)';
}

/// Session metadata has been updated (title, timestamps, custom metadata)
final class SessionUpdateSessionInfoUpdate extends SessionUpdate {
  const SessionUpdateSessionInfoUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateSessionInfoUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateSessionInfoUpdate(
      SessionInfoUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final SessionInfoUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'session_info_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'session_info_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateSessionInfoUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateSessionInfoUpdate(value: $value, extra: $extra)';
}

/// Context window and cost update for the session.
final class SessionUpdateUsageUpdate extends SessionUpdate {
  const SessionUpdateUsageUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateUsageUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateUsageUpdate(
      UsageUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final UsageUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'usage_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'usage_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateUsageUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdateUsageUpdate(value: $value, extra: $extra)';
}

/// Information for the user that is not part of session history.
///
/// No Client capability is required. Clients that do not understand or
/// present notices MAY ignore them.
final class SessionUpdateNotice extends SessionUpdate {
  const SessionUpdateNotice(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateNotice.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateNotice(Notice._fromMap(map, path, _delegatedOmitKeys));
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final Notice value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'notice';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'notice',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateNotice &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdateNotice(value: $value, extra: $extra)';
}

/// A context compaction has been created or updated.
final class SessionUpdateCompactionUpdate extends SessionUpdate {
  const SessionUpdateCompactionUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateCompactionUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateCompactionUpdate(
      CompactionUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final CompactionUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'compaction_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'compaction_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateCompactionUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateCompactionUpdate(value: $value, extra: $extra)';
}

/// A content block appended to a context compaction's retained summary.
final class SessionUpdateCompactionSummaryChunk extends SessionUpdate {
  const SessionUpdateCompactionSummaryChunk(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateCompactionSummaryChunk.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateCompactionSummaryChunk(
      CompactionSummaryChunk._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final CompactionSummaryChunk value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'compaction_summary_chunk';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'compaction_summary_chunk',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateCompactionSummaryChunk &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateCompactionSummaryChunk(value: $value, extra: $extra)';
}

/// Marks the end of this session's history replay.
///
/// Once the Agent receives `session/resume` with a `replayFrom` cursor,
/// it MUST hold live updates for this session until it sends `replay_complete`.
///
/// If the session is already active on the connection, the Client can
/// still receive a live update while waiting for the marker. The Agent
/// sent that update before it received the request.
final class SessionUpdateReplayComplete extends SessionUpdate {
  const SessionUpdateReplayComplete(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateReplayComplete.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateReplayComplete(
      ReplayComplete._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final ReplayComplete value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'replay_complete';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'replay_complete',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateReplayComplete &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateReplayComplete(value: $value, extra: $extra)';
}

/// Announces a child session created and owned by this session, or updates
/// that ownership association's metadata.
final class SessionUpdateSubagentUpdate extends SessionUpdate {
  const SessionUpdateSubagentUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateSubagentUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateSubagentUpdate(
      SubagentUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final SubagentUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'subagent_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'subagent_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateSubagentUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateSubagentUpdate(value: $value, extra: $extra)';
}

/// A message upsert observed in this session's transcript, sent to or
/// received from another session.
final class SessionUpdateSessionMessage extends SessionUpdate {
  const SessionUpdateSessionMessage(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateSessionMessage.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateSessionMessage(
      SessionMessage._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final SessionMessage value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'session_message';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'session_message',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateSessionMessage &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateSessionMessage(value: $value, extra: $extra)';
}

/// One content block appended to a sent or received session message.
final class SessionUpdateSessionMessageChunk extends SessionUpdate {
  const SessionUpdateSessionMessageChunk(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateSessionMessageChunk.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateSessionMessageChunk(
      SessionMessageChunk._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final SessionMessageChunk value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'session_message_chunk';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'session_message_chunk',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateSessionMessageChunk &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateSessionMessageChunk(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [SessionUpdate] variants.
final class SessionUpdateUnknown extends SessionUpdate {
  const SessionUpdateUnknown({this.discriminator, required this.rawJson});

  factory SessionUpdateUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['sessionUpdate'];
    return SessionUpdateUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'SessionUpdateUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Parameters for `session/set_config_option`.
///
/// The Agent MUST support this method when it advertises config options for a
/// session the Client created or resumed. Config options for child sessions are
/// read-only. No child session capability currently permits this method.
///
/// The Agent MUST NOT reject the request solely because foreground work is active.
/// The Agent decides whether the change applies to work in progress or only to
/// future work.
///
/// If the `configId` is unknown or the value is invalid, the Agent MUST return
/// `-32602` (Invalid params) and leave the configuration unchanged.
///
/// See protocol docs: [Session Config Options](https://agentclientprotocol.com/protocol/v2/session-config-options#setting-a-config-option)
sealed class SetSessionConfigOptionRequest {
  const SetSessionConfigOptionRequest();

  /// The ID of the session to set the configuration option for.
  SessionId get sessionId;

  /// The ID of the configuration option to set.
  SessionConfigId get configId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  Map<String, Object?>? get meta;

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory SetSessionConfigOptionRequest.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'id':
        return SetSessionConfigOptionRequestId.fromJson(map, path);
      case 'boolean':
        return SetSessionConfigOptionRequestBoolean.fromJson(map, path);
      default:
        return SetSessionConfigOptionRequestUnknown.fromJson(map, path);
    }
  }
}

/// A `SessionConfigValueId` string value (`type: "id"`).
final class SetSessionConfigOptionRequestId
    extends SetSessionConfigOptionRequest {
  const SetSessionConfigOptionRequestId({
    required this.sessionId,
    required this.configId,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory SetSessionConfigOptionRequestId.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SetSessionConfigOptionRequestId(
      sessionId: AcpJson.readRequired<SessionId>(
        map,
        'sessionId',
        AcpJson.expectString,
        parentPath: path,
      ),
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: AcpJson.readRequired<SessionConfigValueId>(
        map,
        'value',
        AcpJson.expectString,
        parentPath: path,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'type',
    'sessionId',
    'configId',
    '_meta',
    'value',
  };

  @override
  final SessionId sessionId;
  @override
  final SessionConfigId configId;
  @override
  final Map<String, Object?>? meta;

  /// The value ID.
  final SessionConfigValueId value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'id';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'configId': configId,
    if (meta != null) '_meta': meta!,
    'value': value,
    'type': 'id',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionConfigOptionRequestId &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.configId, configId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(configId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SetSessionConfigOptionRequestId(sessionId: $sessionId, configId: $configId, meta: $meta, value: $value, extra: $extra)';
}

/// A boolean value (`type: "boolean"`).
final class SetSessionConfigOptionRequestBoolean
    extends SetSessionConfigOptionRequest {
  const SetSessionConfigOptionRequestBoolean({
    required this.sessionId,
    required this.configId,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory SetSessionConfigOptionRequestBoolean.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SetSessionConfigOptionRequestBoolean(
      sessionId: AcpJson.readRequired<SessionId>(
        map,
        'sessionId',
        AcpJson.expectString,
        parentPath: path,
      ),
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      value: AcpJson.readRequired<bool>(
        map,
        'value',
        AcpJson.expectBool,
        parentPath: path,
      ),
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{
    'type',
    'sessionId',
    'configId',
    '_meta',
    'value',
  };

  @override
  final SessionId sessionId;
  @override
  final SessionConfigId configId;
  @override
  final Map<String, Object?>? meta;

  /// The boolean value.
  final bool value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'boolean';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'configId': configId,
    if (meta != null) '_meta': meta!,
    'value': value,
    'type': 'boolean',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionConfigOptionRequestBoolean &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.configId, configId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(configId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SetSessionConfigOptionRequestBoolean(sessionId: $sessionId, configId: $configId, meta: $meta, value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [SetSessionConfigOptionRequest] variants.
final class SetSessionConfigOptionRequestUnknown
    extends SetSessionConfigOptionRequest {
  const SetSessionConfigOptionRequestUnknown({
    required this.sessionId,
    required this.configId,
    this.meta,
    this.discriminator,
    required this.rawJson,
  });

  factory SetSessionConfigOptionRequestUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return SetSessionConfigOptionRequestUnknown(
      sessionId: AcpJson.readRequired<SessionId>(
        map,
        'sessionId',
        AcpJson.expectString,
        parentPath: path,
      ),
      configId: AcpJson.readRequired<SessionConfigId>(
        map,
        'configId',
        AcpJson.expectString,
        parentPath: path,
      ),
      meta: AcpJson.readOptional<Map<String, Object?>>(
        map,
        '_meta',
        AcpJson.expectMap,
        parentPath: path,
        defaultOnError: true,
      ),
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final SessionId sessionId;
  @override
  final SessionConfigId configId;
  @override
  final Map<String, Object?>? meta;
  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionConfigOptionRequestUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'SetSessionConfigOptionRequestUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// Response to `session/set_config_option` method.
final class SetSessionConfigOptionResponse {
  const SetSessionConfigOptionResponse({
    required this.configOptions,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SetSessionConfigOptionResponse.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SetSessionConfigOptionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SetSessionConfigOptionResponse(
    configOptions: AcpJson.readRequired<List<SessionConfigOption>>(
      map,
      'configOptions',
      (v, p) => AcpJson.expectList<SessionConfigOption>(
        v,
        SessionConfigOption.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'configOptions', '_meta'};

  /// The full set of configuration options and their current values.
  final List<SessionConfigOption> configOptions;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'configOptions': configOptions
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  SetSessionConfigOptionResponse copyWith({
    List<SessionConfigOption>? configOptions,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SetSessionConfigOptionResponse(
    configOptions: configOptions ?? this.configOptions,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionConfigOptionResponse &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SetSessionConfigOptionResponse(configOptions: $configOptions, meta: $meta)';
}

/// Request parameters for setting the title of a session.
///
/// Only available if the Agent supports the `session.title` capability.
///
/// The Agent MUST NOT reject the request solely because the session isn't
/// active on this connection. If the session does not exist, the Agent MUST
/// respond with `-32002` (Resource not found) and copy `params.sessionId` to
/// `data.sessionId`.
///
/// The Agent MUST store the title before returning success. If it cannot store
/// the title, it returns an error. The Agent SHOULD NOT replace the stored
/// title with one it generates.
///
/// See protocol docs: [Setting a title](https://agentclientprotocol.com/protocol/v2/session-titles#setting-a-title)
final class SetSessionTitleRequest {
  const SetSessionTitleRequest({
    required this.sessionId,
    required this.title,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SetSessionTitleRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SetSessionTitleRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SetSessionTitleRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    title: AcpJson.readRequired<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'sessionId', 'title', '_meta'};

  /// The ID of the session to rename.
  final SessionId sessionId;

  /// The new title for the session, in plain text.
  ///
  /// Required and non-null. The Agent MAY normalize the title before storing it,
  /// for example by trimming whitespace or truncating it.
  ///
  /// If the title is empty after normalization or fails the Agent's other
  /// validation rules, the Agent MUST respond with `-32602` (Invalid params).
  /// The error message explains why the title is invalid.
  final String title;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'title': title,
    if (meta != null) '_meta': meta!,
  };

  SetSessionTitleRequest copyWith({
    SessionId? sessionId,
    String? title,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SetSessionTitleRequest(
    sessionId: sessionId ?? this.sessionId,
    title: title ?? this.title,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionTitleRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(title),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SetSessionTitleRequest(sessionId: $sessionId, title: $title, meta: $meta)';
}

/// Response from setting the title of a session.
///
/// See protocol docs: [Setting a title](https://agentclientprotocol.com/protocol/v2/session-titles#setting-a-title)
final class SetSessionTitleResponse {
  const SetSessionTitleResponse({
    required this.title,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SetSessionTitleResponse.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SetSessionTitleResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SetSessionTitleResponse(
    title: AcpJson.readRequired<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'title', '_meta'};

  /// The title the Agent stored, in plain text.
  ///
  /// It differs from the requested title if the Agent normalized it. Clients SHOULD
  /// display this value rather than the one they sent.
  final String title;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'title': title,
    if (meta != null) '_meta': meta!,
  };

  SetSessionTitleResponse copyWith({
    String? title,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SetSessionTitleResponse(
    title: title ?? this.title,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionTitleResponse &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(title),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'SetSessionTitleResponse(title: $title, meta: $meta)';
}

/// A snapshot of the session's aggregate foreground activity.
///
/// Foreground work is the Agent's active response or workflow in the session,
/// including model processing, tool execution, and waiting for user action needed
/// to continue that work. It can start with a prompt or be Agent-initiated, for
/// example to pursue an ongoing goal or follow up on a completed background task.
/// Either way, the Agent MUST report `running` when foreground work starts,
/// or `requires_action` if it starts blocked on user action, and `idle` when it
/// ends. The Agent SHOULD include a stop reason on that idle update.
/// Agent-initiated work does not require a prompt request or a synthetic user
/// message.
///
/// `running` may precede user-message insertion, for example during a foreground
/// hook. It is not acknowledgment of insertion, and rejecting a prompt does not
/// itself end foreground work.
///
/// Background activity can continue and emit other `session/update` notifications
/// while `idle`. Those notifications, including a detached task's progress or
/// completion, do not by themselves change this state. A permission request only
/// warrants `requires_action` when foreground work is blocked on user action.
///
/// The Agent SHOULD report `requires_action` when the foreground workflow as a
/// whole cannot progress without user action, including permissions or elicitations.
/// Once reported, it MUST report `running` when progress resumes, or `idle` when
/// work ends without resuming.
/// If other foreground work can progress, the state remains `running`. Resolving
/// one of several requests does not itself change the state. Agents SHOULD ignore
/// responses for work that has already ended rather than use them to resume it.
///
/// A new session defaults to idle until a state update reports otherwise.
/// Resume MUST send a current-state snapshot after any replay and before its
/// response. The snapshot reports foreground state after resuming.
/// The response alone does not imply idle.
/// Repeated snapshots are idempotent, not additional work or completions.
/// A repeated state may carry updated information without another state transition.
/// The Agent MUST report `idle` when no foreground activity remains. Completing
/// an individual activity while other foreground work continues does not require
/// an idle boundary. Local commands use the same lifecycle even without model work.
///
/// See protocol docs: [Session States](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#session-states)
sealed class StateUpdate {
  const StateUpdate();

  /// Discriminator wire value (`state`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory StateUpdate.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['state'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'running':
        return StateUpdateRunning.fromJson(map, path);
      case 'idle':
        return StateUpdateIdle.fromJson(map, path);
      case 'requires_action':
        return StateUpdateRequiresAction.fromJson(map, path);
      case 'unknown':
        return StateUpdateUnknownVariant.fromJson(map, path);
      default:
        return StateUpdateUnknown.fromJson(map, path);
    }
  }
}

/// Foreground work is in progress.
final class StateUpdateRunning extends StateUpdate {
  const StateUpdateRunning(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory StateUpdateRunning.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return StateUpdateRunning(
      RunningStateUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'state'};

  final RunningStateUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'running';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'state': 'running',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StateUpdateRunning &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'StateUpdateRunning(value: $value, extra: $extra)';
}

/// No foreground work is active. Background activity may continue.
final class StateUpdateIdle extends StateUpdate {
  const StateUpdateIdle(this.value, {this.extra = const <String, Object?>{}});

  factory StateUpdateIdle.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final payloadMap = AcpJson.omitKeys(map, _delegatedOmitKeys);
    return StateUpdateIdle(IdleStateUpdate.fromJson(payloadMap, path));
  }

  static const Set<String> _delegatedOmitKeys = <String>{'state'};

  final IdleStateUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'idle';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'state': 'idle',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StateUpdateIdle &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'StateUpdateIdle(value: $value, extra: $extra)';
}

/// Foreground work is blocked on user action.
final class StateUpdateRequiresAction extends StateUpdate {
  const StateUpdateRequiresAction(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory StateUpdateRequiresAction.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return StateUpdateRequiresAction(
      RequiresActionStateUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'state'};

  final RequiresActionStateUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'requires_action';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'state': 'requires_action',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StateUpdateRequiresAction &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'StateUpdateRequiresAction(value: $value, extra: $extra)';
}

/// The Agent cannot currently determine foreground activity.
/// This replaces previously confirmed activity without ending the work or session.
final class StateUpdateUnknownVariant extends StateUpdate {
  const StateUpdateUnknownVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory StateUpdateUnknownVariant.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return StateUpdateUnknownVariant(
      UnknownStateUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'state'};

  final UnknownStateUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'unknown';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'state': 'unknown',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StateUpdateUnknownVariant &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'StateUpdateUnknownVariant(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [StateUpdate] variants.
final class StateUpdateUnknown extends StateUpdate {
  const StateUpdateUnknown({this.discriminator, required this.rawJson});

  factory StateUpdateUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['state'];
    return StateUpdateUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StateUpdateUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'StateUpdateUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// String format types for string properties in elicitation schemas.
extension type const StringFormat(String value) {
  factory StringFormat.fromJson(Object? json, [String path = r'$']) =>
      StringFormat(AcpJson.expectString(json, path));

  /// Email address format.
  static const StringFormat email = StringFormat('email');

  /// URI format.
  static const StringFormat uri = StringFormat('uri');

  /// Date format (YYYY-MM-DD).
  static const StringFormat date = StringFormat('date');

  /// Date-time format (RFC 3339).
  static const StringFormat dateTime = StringFormat('date-time');

  /// All specification-defined values for [StringFormat].
  static const List<StringFormat> values = <StringFormat>[
    email,
    uri,
    date,
    dateTime,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// String item schema for multi-select enum properties.
final class StringMultiSelectItems {
  const StringMultiSelectItems({
    required this.enumField,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory StringMultiSelectItems.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static StringMultiSelectItems _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => StringMultiSelectItems(
    enumField: AcpJson.readRequired<List<String>>(
      map,
      'enum',
      AcpJson.expectStringList,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'enum', '_meta'};

  /// Allowed enum values. Must contain at least one value.
  final List<String> enumField;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'enum': enumField,
    if (meta != null) '_meta': meta!,
  };

  StringMultiSelectItems copyWith({
    List<String>? enumField,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => StringMultiSelectItems(
    enumField: enumField ?? this.enumField,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StringMultiSelectItems &&
          AcpJson.deepEquals(other.enumField, enumField) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(enumField),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'StringMultiSelectItems(enumField: $enumField, meta: $meta)';
}

/// Schema for string properties in an elicitation form.
///
/// When `enum` or `oneOf` is set, this represents a single-select enum
/// with `"type": "string"`.
final class StringPropertySchema {
  const StringPropertySchema({
    this.title,
    this.description,
    this.minLength,
    this.maxLength,
    this.format,
    this.defaultField,
    this.enumField,
    this.oneOf,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory StringPropertySchema.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static StringPropertySchema _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => StringPropertySchema(
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    minLength: AcpJson.readOptional<int>(
      map,
      'minLength',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: false,
    ),
    maxLength: AcpJson.readOptional<int>(
      map,
      'maxLength',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: false,
    ),
    format: AcpJson.readOptional<StringFormat>(
      map,
      'format',
      StringFormat.fromJson,
      parentPath: path,
      defaultOnError: false,
    ),
    defaultField: AcpJson.readOptional<String>(
      map,
      'default',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    enumField: AcpJson.readOptional<List<String>>(
      map,
      'enum',
      AcpJson.expectStringList,
      parentPath: path,
      defaultOnError: false,
    ),
    oneOf: AcpJson.readOptional<List<EnumOption>>(
      map,
      'oneOf',
      (v, p) => AcpJson.expectList<EnumOption>(v, EnumOption.fromJson, path: p),
      parentPath: path,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'title',
    'description',
    'minLength',
    'maxLength',
    'format',
    'default',
    'enum',
    'oneOf',
    '_meta',
  };

  /// Optional plain-text label for this field in the form.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Plain-text help for the user filling out this field.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// Minimum string length.
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no minimum length constraint.
  final int? minLength;

  /// Maximum string length.
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no maximum length constraint.
  final int? maxLength;

  /// String format.
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no format constraint.
  final StringFormat? format;

  /// Default value.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no default value is provided.
  final String? defaultField;

  /// Enum values for untitled single-select enums.
  /// Must contain at least one value when present.
  /// Optional. Omitted and `null` are equivalent and mean no untitled single-select choices are
  /// declared by `enum`.
  final List<String>? enumField;

  /// Titled enum options for titled single-select enums.
  /// Must contain at least one option when present.
  /// Optional. Omitted and `null` are equivalent and mean no titled single-select choices are
  /// declared by `oneOf`.
  final List<EnumOption>? oneOf;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (title != null) 'title': title!,
    if (description != null) 'description': description!,
    if (minLength != null) 'minLength': minLength!,
    if (maxLength != null) 'maxLength': maxLength!,
    if (format != null) 'format': format!.toJson(),
    if (defaultField != null) 'default': defaultField!,
    if (enumField != null) 'enum': enumField!,
    if (oneOf != null)
      'oneOf': oneOf!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  StringPropertySchema copyWith({
    Object? title = acpUnset,
    Object? description = acpUnset,
    Object? minLength = acpUnset,
    Object? maxLength = acpUnset,
    Object? format = acpUnset,
    Object? defaultField = acpUnset,
    Object? enumField = acpUnset,
    Object? oneOf = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => StringPropertySchema(
    title: identical(title, acpUnset) ? this.title : title as String?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    minLength: identical(minLength, acpUnset)
        ? this.minLength
        : minLength as int?,
    maxLength: identical(maxLength, acpUnset)
        ? this.maxLength
        : maxLength as int?,
    format: identical(format, acpUnset) ? this.format : format as StringFormat?,
    defaultField: identical(defaultField, acpUnset)
        ? this.defaultField
        : defaultField as String?,
    enumField: identical(enumField, acpUnset)
        ? this.enumField
        : enumField as List<String>?,
    oneOf: identical(oneOf, acpUnset) ? this.oneOf : oneOf as List<EnumOption>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StringPropertySchema &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.minLength, minLength) &&
          AcpJson.deepEquals(other.maxLength, maxLength) &&
          AcpJson.deepEquals(other.format, format) &&
          AcpJson.deepEquals(other.defaultField, defaultField) &&
          AcpJson.deepEquals(other.enumField, enumField) &&
          AcpJson.deepEquals(other.oneOf, oneOf) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(minLength),
    AcpJson.deepHash(maxLength),
    AcpJson.deepHash(format),
    AcpJson.deepHash(defaultField),
    AcpJson.deepHash(enumField),
    AcpJson.deepHash(oneOf),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'StringPropertySchema(title: $title, description: $description, minLength: $minLength, maxLength: $maxLength, format: $format, defaultField: $defaultField, enumField: $enumField, oneOf: $oneOf, meta: $meta)';
}

/// Client-initiated session mutations permitted for a specific subagent session.
///
/// A mutation requires an explicit per-child capability. Support for the method
/// on ordinary sessions does not grant support on a child.
///
/// See protocol docs: [Restricted methods](https://agentclientprotocol.com/protocol/v2/subagents#restricted-methods)
final class SubagentSessionCapabilities {
  const SubagentSessionCapabilities({
    this.cancel,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SubagentSessionCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SubagentSessionCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SubagentSessionCapabilities(
    cancel: AcpJson.readOptional<SessionCancelCapabilities>(
      map,
      'cancel',
      SessionCancelCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'cancel', '_meta'};

  /// Permits the Client to cancel this child's current work without ending
  /// the session. Omitted and `null` are equivalent and mean unsupported. An object (including
  /// `{}`) means supported.
  final SessionCancelCapabilities? cancel;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (cancel != null) 'cancel': cancel!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SubagentSessionCapabilities copyWith({
    Object? cancel = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SubagentSessionCapabilities(
    cancel: identical(cancel, acpUnset)
        ? this.cancel
        : cancel as SessionCancelCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubagentSessionCapabilities &&
          AcpJson.deepEquals(other.cancel, cancel) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cancel),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SubagentSessionCapabilities(cancel: $cancel, meta: $meta)';
}

/// Notification that the enclosing parent session created and owns a child session.
///
/// Later updates modify the existing association's metadata, not its ownership.
///
/// Sent on the immediate parent session. The first update for an unknown
/// `sessionId` announces the child and MUST be sent
/// before any live request or notification bearing the child's session ID,
/// including messages naming it as sender or recipient. Child events are
/// delivered automatically. No separate child resume or subscription is needed.
/// Understanding this update, registering child sessions, and applying their
/// operation restrictions are baseline requirements. No Client capability
/// is required.
///
/// Only `sessionId` is required. Other fields have
/// patch semantics: omitted fields leave the stored value unchanged, `null`
/// clears or unsets the value, and concrete values replace it. A concrete
/// `_meta` object instead patches the stored metadata by top-level key. For
/// `state`, `null` removes the current state report and leaves activity
/// unconfirmed. It does not report idle or cancellation. A child whose capabilities are
/// unset permits no Client-initiated session mutations.
///
/// `cwd` and `additionalDirectories` report where the Agent placed the child.
/// While unset, each inherits the immediate parent's effective value.
/// The title and description provide the parent's display metadata for the
/// child. Agents SHOULD mirror known child state changes in the parent's
/// `state` using the same `StateUpdate` snapshot as the
/// ordinary `state_update` notification on the child session. This reports
/// child state, not a separate parent-owned lifecycle. Clients MUST
/// apply duplicate reports idempotently.
/// Completing or cancelling work does not end the association: the parent may
/// message the same child again. Individual messages and their outcomes do not
/// change this association.
///
/// See protocol docs: [Subagents](https://agentclientprotocol.com/protocol/v2/subagents)
final class SubagentUpdate {
  const SubagentUpdate({
    required this.sessionId,
    this.title,
    this.description,
    this.capabilities,
    this.state,
    this.cwd,
    this.additionalDirectories,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SubagentUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SubagentUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SubagentUpdate(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    description: AcpJson.readOptional<String>(
      map,
      'description',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    capabilities: AcpJson.readOptional<SubagentSessionCapabilities>(
      map,
      'capabilities',
      SubagentSessionCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    state: AcpJson.readOptional<StateUpdate>(
      map,
      'state',
      StateUpdate.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    cwd: AcpJson.readOptional<AbsolutePath>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    additionalDirectories: AcpJson.readOptional<List<AbsolutePath>>(
      map,
      'additionalDirectories',
      (v, p) =>
          AcpJson.expectList<AbsolutePath>(v, AcpJson.expectString, path: p),
      parentPath: path,
      defaultOnError: false,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'title',
    'description',
    'capabilities',
    'state',
    'cwd',
    'additionalDirectories',
    '_meta',
  };

  /// The opaque session ID identifying the child in all ACP messages.
  final SessionId sessionId;

  /// The parent's human-readable display title for this child, in plain text. It need not be unique.
  ///
  /// Optional and nullable. Omitted means unchanged. `null` clears it. If no
  /// title is set, the Client chooses a fallback presentation.
  final String? title;

  /// The parent's human-readable description of the child's role or purpose.
  /// May contain Markdown.
  ///
  /// Optional and nullable. Omitted means unchanged. `null` clears it. This is
  /// current display metadata, not the history of instructions sent to the child.
  final String? description;

  /// Client-initiated session mutations permitted for this subagent session.
  ///
  /// Read-only operations retain their normal protocol semantics and
  /// capability requirements.
  final SubagentSessionCapabilities? capabilities;

  /// The child's current foreground state, mirrored onto its parent association.
  ///
  /// Optional and nullable. Omitted means unchanged. `null` removes the
  /// current report and leaves activity unconfirmed (not idle or cancelled).
  /// A concrete `StateUpdate` replaces the entire previous snapshot.
  final StateUpdate? state;

  /// The child's working directory. Must be an absolute path.
  ///
  /// Optional and nullable. Omitted means unchanged. `null` clears the
  /// reported value. While unset, the child inherits its immediate parent's
  /// effective working directory.
  final AbsolutePath? cwd;

  /// Additional workspace roots for the child. Each path MUST be absolute.
  ///
  /// Optional and nullable. Omitted means unchanged. `null` clears the
  /// reported value. While unset, the child inherits its immediate parent's
  /// effective additional directories, independently of `cwd`. A concrete
  /// array replaces the whole list. `[]` reports no additional directories.
  final List<AbsolutePath>? additionalDirectories;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (title != null) 'title': title!,
    if (description != null) 'description': description!,
    if (capabilities != null) 'capabilities': capabilities!.toJson(),
    if (state != null) 'state': state!.toJson(),
    if (cwd != null) 'cwd': cwd!,
    if (additionalDirectories != null)
      'additionalDirectories': additionalDirectories!,
    if (meta != null) '_meta': meta!,
  };

  SubagentUpdate copyWith({
    SessionId? sessionId,
    Object? title = acpUnset,
    Object? description = acpUnset,
    Object? capabilities = acpUnset,
    Object? state = acpUnset,
    Object? cwd = acpUnset,
    Object? additionalDirectories = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SubagentUpdate(
    sessionId: sessionId ?? this.sessionId,
    title: identical(title, acpUnset) ? this.title : title as String?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    capabilities: identical(capabilities, acpUnset)
        ? this.capabilities
        : capabilities as SubagentSessionCapabilities?,
    state: identical(state, acpUnset) ? this.state : state as StateUpdate?,
    cwd: identical(cwd, acpUnset) ? this.cwd : cwd as AbsolutePath?,
    additionalDirectories: identical(additionalDirectories, acpUnset)
        ? this.additionalDirectories
        : additionalDirectories as List<AbsolutePath>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubagentUpdate &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.capabilities, capabilities) &&
          AcpJson.deepEquals(other.state, state) &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(
            other.additionalDirectories,
            additionalDirectories,
          ) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(title),
    AcpJson.deepHash(description),
    AcpJson.deepHash(capabilities),
    AcpJson.deepHash(state),
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SubagentUpdate(sessionId: $sessionId, title: $title, description: $description, capabilities: $capabilities, state: $state, cwd: $cwd, additionalDirectories: $additionalDirectories, meta: $meta)';
}

/// Client-provided system-level instructions for a session.
///
/// Clients MUST only send this when the Agent advertises
/// `session.systemPrompt`. Agents that cannot apply it, for example because of
/// an unadvertised mode or an unsupported content block type, MUST return an
/// error instead of creating or resuming the session.
final class SystemPrompt {
  const SystemPrompt({
    required this.mode,
    required this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SystemPrompt.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SystemPrompt _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SystemPrompt(
    mode: AcpJson.readRequired<SystemPromptMode>(
      map,
      'mode',
      SystemPromptMode.fromJson,
      parentPath: path,
    ),
    content: AcpJson.readRequired<List<ContentBlock>>(
      map,
      'content',
      (v, p) =>
          AcpJson.expectList<ContentBlock>(v, ContentBlock.fromJson, path: p),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'mode', 'content', '_meta'};

  /// How the Agent combines `content` with its own instructions.
  ///
  /// Required. Agents MUST return an error for a mode they do not support rather than
  /// treating it as `append` or `override`.
  final SystemPromptMode mode;

  /// The system prompt content.
  ///
  /// Agents advertising the capability MUST accept `text` content blocks.
  /// Clients MUST NOT send other content block types until a future
  /// capability allows them, and Agents MUST return an error for content
  /// blocks they do not support, including unknown types.
  ///
  /// Clients MUST NOT send an empty array. Agents MAY reject one with
  /// `-32602` without creating or resuming the session.
  final List<ContentBlock> content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'mode': mode.toJson(),
    'content': content.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  SystemPrompt copyWith({
    SystemPromptMode? mode,
    List<ContentBlock>? content,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SystemPrompt(
    mode: mode ?? this.mode,
    content: content ?? this.content,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SystemPrompt &&
          AcpJson.deepEquals(other.mode, mode) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(mode),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SystemPrompt(mode: $mode, content: $content, meta: $meta)';
}

/// How the Agent combines a Client-provided system prompt with its own instructions.
///
/// Unknown modes are preserved so they can be stored,
/// proxied, or forwarded. An Agent MUST return an error for a mode it does not
/// support rather than treating it as `append` or `override`.
extension type const SystemPromptMode(String value) {
  factory SystemPromptMode.fromJson(Object? json, [String path = r'$']) =>
      SystemPromptMode(AcpJson.expectString(json, path));

  /// Add the content to the Agent's own instructions rather than replacing them.
  ///
  /// Every Agent that advertises `session.systemPrompt` supports this mode.
  /// Agents SHOULD give the content system-level precedence, for example in the
  /// model's system prompt or developer instructions rather than in user-turn
  /// content. Where it is placed and how it is formatted is implementation-defined.
  static const SystemPromptMode append = SystemPromptMode('append');

  /// Replace the Agent's built-in default instructions with the content.
  ///
  /// This does not change tool availability, MCP servers, permissions, or session
  /// configuration. Context the Agent supplies from the workspace or environment
  /// MAY still be included. Clients that use this mode take responsibility for any
  /// tool guidance or safety instructions the Agent's default instructions
  /// provided, and MUST only use it when the Agent advertises
  /// `session.systemPrompt.mode.override`.
  static const SystemPromptMode overrideValue = SystemPromptMode('override');

  /// All specification-defined values for [SystemPromptMode].
  static const List<SystemPromptMode> values = <SystemPromptMode>[
    append,
    overrideValue,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// A display-only reference to an Agent-owned terminal.
///
/// Terminal state and output are delivered separately through
/// `terminal_update` and `terminal_output_chunk` session updates.
final class Terminal {
  const Terminal({
    required this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Terminal.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Terminal _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Terminal(
    terminalId: AcpJson.readRequired<TerminalId>(
      map,
      'terminalId',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'terminalId', '_meta'};

  /// The ID of the terminal to display.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'terminalId': terminalId,
    if (meta != null) '_meta': meta!,
  };

  Terminal copyWith({
    TerminalId? terminalId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Terminal(
    terminalId: terminalId ?? this.terminalId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Terminal &&
          AcpJson.deepEquals(other.terminalId, terminalId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(terminalId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'Terminal(terminalId: $terminalId, meta: $meta)';
}

/// Capabilities for terminal authentication methods.
///
/// Supplying `{}` means the Client can reproduce the configured Agent
/// invocation in an interactive terminal and supports terminal authentication
/// methods.
final class TerminalAuthCapabilities {
  const TerminalAuthCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalAuthCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalAuthCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalAuthCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  TerminalAuthCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalAuthCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalAuthCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'TerminalAuthCapabilities(meta: $meta)';
}

/// Capability to cancel a terminal with `terminal/cancel`.
///
/// Supplying `{}` advertises support. An omitted or `null` `cancel` does not.
final class TerminalCancelCapabilities {
  const TerminalCancelCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalCancelCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalCancelCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalCancelCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  TerminalCancelCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalCancelCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalCancelCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'TerminalCancelCapabilities(meta: $meta)';
}

/// Client-initiated controls a terminal currently supports.
///
/// See protocol docs: [Cancelling Terminals](https://agentclientprotocol.com/protocol/v2/tool-calls#cancelling-terminals)
final class TerminalCapabilities {
  const TerminalCapabilities({
    this.cancel,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalCapabilities(
    cancel: AcpJson.readOptional<TerminalCancelCapabilities>(
      map,
      'cancel',
      TerminalCancelCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'cancel', '_meta'};

  /// Permits the Client to cancel this terminal with `terminal/cancel`.
  ///
  /// Omitted and `null` are equivalent and mean unsupported. An object (including `{}`)
  /// means supported. Agents SHOULD stop advertising it once the terminal reports `exitStatus`.
  final TerminalCancelCapabilities? cancel;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (cancel != null) 'cancel': cancel!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  TerminalCapabilities copyWith({
    Object? cancel = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalCapabilities(
    cancel: identical(cancel, acpUnset)
        ? this.cancel
        : cancel as TerminalCancelCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalCapabilities &&
          AcpJson.deepEquals(other.cancel, cancel) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cancel),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'TerminalCapabilities(cancel: $cancel, meta: $meta)';
}

/// Exit information for an Agent-owned terminal.
///
/// The presence of this object marks the terminal as exited, even when neither
/// an exit code nor a signal is known.
final class TerminalExitStatus {
  const TerminalExitStatus({
    this.exitCode,
    this.signal,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalExitStatus.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalExitStatus _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalExitStatus(
    exitCode: AcpJson.readOptional<int>(
      map,
      'exitCode',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    signal: AcpJson.readOptional<String>(
      map,
      'signal',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'exitCode', 'signal', '_meta'};

  /// Process exit code as the platform reports it, when known. Negative values are
  /// allowed, for example signed Windows exit codes. Omitted and `null` are equivalent.
  final int? exitCode;

  /// Signal that terminated the process, when known.
  ///
  /// Agents SHOULD use the conventional platform signal name. POSIX examples
  /// include `SIGTERM`, `SIGKILL`, and `SIGINT`. Other platforms may use a
  /// platform-specific name. Omitted and `null` are equivalent.
  final String? signal;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (exitCode != null) 'exitCode': exitCode!,
    if (signal != null) 'signal': signal!,
    if (meta != null) '_meta': meta!,
  };

  TerminalExitStatus copyWith({
    Object? exitCode = acpUnset,
    Object? signal = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalExitStatus(
    exitCode: identical(exitCode, acpUnset) ? this.exitCode : exitCode as int?,
    signal: identical(signal, acpUnset) ? this.signal : signal as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalExitStatus &&
          AcpJson.deepEquals(other.exitCode, exitCode) &&
          AcpJson.deepEquals(other.signal, signal) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(exitCode),
    AcpJson.deepHash(signal),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'TerminalExitStatus(exitCode: $exitCode, signal: $signal, meta: $meta)';
}

/// Unique identifier for an Agent-owned terminal within a session.
typedef TerminalId = String;

/// An authoritative replacement snapshot of terminal output bytes.
final class TerminalOutput {
  const TerminalOutput({
    required this.data,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalOutput.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalOutput _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalOutput(
    data: AcpJson.readRequired<String>(
      map,
      'data',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'data', '_meta'};

  /// Base64-encoded replacement terminal output bytes.
  final String data;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'data': data,
    if (meta != null) '_meta': meta!,
  };

  TerminalOutput copyWith({
    String? data,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalOutput(
    data: data ?? this.data,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalOutput &&
          AcpJson.deepEquals(other.data, data) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(data),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'TerminalOutput(data: $data, meta: $meta)';
}

/// A chunk of bytes appended to an Agent-owned terminal's output.
final class TerminalOutputChunk {
  const TerminalOutputChunk({
    required this.terminalId,
    required this.data,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalOutputChunk.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalOutputChunk _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalOutputChunk(
    terminalId: AcpJson.readRequired<TerminalId>(
      map,
      'terminalId',
      AcpJson.expectString,
      parentPath: path,
    ),
    data: AcpJson.readRequired<String>(
      map,
      'data',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'terminalId', 'data', '_meta'};

  /// The terminal receiving these bytes.
  final TerminalId terminalId;

  /// Independently base64-encoded terminal output bytes.
  final String data;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  /// This metadata is scoped to the chunk and does not patch stored metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'terminalId': terminalId,
    'data': data,
    if (meta != null) '_meta': meta!,
  };

  TerminalOutputChunk copyWith({
    TerminalId? terminalId,
    String? data,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalOutputChunk(
    terminalId: terminalId ?? this.terminalId,
    data: data ?? this.data,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalOutputChunk &&
          AcpJson.deepEquals(other.terminalId, terminalId) &&
          AcpJson.deepEquals(other.data, data) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(terminalId),
    AcpJson.deepHash(data),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'TerminalOutputChunk(terminalId: $terminalId, data: $data, meta: $meta)';
}

/// The size of an Agent-owned terminal in character cells.
final class TerminalSize {
  const TerminalSize({
    required this.cols,
    required this.rows,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalSize.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalSize _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalSize(
    cols: AcpJson.readRequired<int>(
      map,
      'cols',
      AcpJson.expectInt,
      parentPath: path,
    ),
    rows: AcpJson.readRequired<int>(
      map,
      'rows',
      AcpJson.expectInt,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'cols', 'rows', '_meta'};

  /// Number of columns. At least 1.
  final int cols;

  /// Number of rows. At least 1.
  final int rows;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'cols': cols,
    'rows': rows,
    if (meta != null) '_meta': meta!,
  };

  TerminalSize copyWith({
    int? cols,
    int? rows,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalSize(
    cols: cols ?? this.cols,
    rows: rows ?? this.rows,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalSize &&
          AcpJson.deepEquals(other.cols, cols) &&
          AcpJson.deepEquals(other.rows, rows) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cols),
    AcpJson.deepHash(rows),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'TerminalSize(cols: $cols, rows: $rows, meta: $meta)';
}

/// An upsert for the stored state of an Agent-owned terminal.
///
/// Only `terminalId` is required. Other fields have patch
/// semantics: omitted fields leave the stored value unchanged, `null` clears
/// it, and concrete values replace it. A concrete `_meta` object instead
/// patches the stored metadata by top-level key. When the terminal ID is new,
/// omitted fields start unknown.
final class TerminalUpdate {
  const TerminalUpdate({
    required this.terminalId,
    this.command,
    this.cwd,
    this.output,
    this.exitStatus,
    this.size,
    this.capabilities,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalUpdate(
    terminalId: AcpJson.readRequired<TerminalId>(
      map,
      'terminalId',
      AcpJson.expectString,
      parentPath: path,
    ),
    command: AcpJson.readOptional<String>(
      map,
      'command',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    cwd: AcpJson.readOptional<AbsolutePath>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    output: AcpJson.readOptional<TerminalOutput>(
      map,
      'output',
      TerminalOutput.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    exitStatus: AcpJson.readOptional<TerminalExitStatus>(
      map,
      'exitStatus',
      TerminalExitStatus.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    size: AcpJson.readOptional<TerminalSize>(
      map,
      'size',
      TerminalSize.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    capabilities: AcpJson.readOptional<TerminalCapabilities>(
      map,
      'capabilities',
      TerminalCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'terminalId',
    'command',
    'cwd',
    'output',
    'exitStatus',
    'size',
    'capabilities',
    '_meta',
  };

  /// Unique identifier for this terminal within the session.
  final TerminalId terminalId;

  /// The command being run.
  final String? command;

  /// The absolute working directory of the command.
  final AbsolutePath? cwd;

  /// An authoritative replacement snapshot of terminal output bytes.
  final TerminalOutput? output;

  /// Exit information. A concrete object marks the terminal as exited.
  final TerminalExitStatus? exitStatus;

  /// The terminal size the command runs with, when known.
  ///
  /// Clients can render output at this size so that column layouts, progress bars,
  /// and cursor-positioned output display as the program wrote them.
  final TerminalSize? size;

  /// Client-initiated controls this terminal currently supports, such as cancellation.
  ///
  /// Omission leaves the capabilities unchanged, `null` clears them, and an object replaces
  /// the whole previous value. A new terminal starts with none.
  final TerminalCapabilities? capabilities;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'terminalId': terminalId,
    if (command != null) 'command': command!,
    if (cwd != null) 'cwd': cwd!,
    if (output != null) 'output': output!.toJson(),
    if (exitStatus != null) 'exitStatus': exitStatus!.toJson(),
    if (size != null) 'size': size!.toJson(),
    if (capabilities != null) 'capabilities': capabilities!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  TerminalUpdate copyWith({
    TerminalId? terminalId,
    Object? command = acpUnset,
    Object? cwd = acpUnset,
    Object? output = acpUnset,
    Object? exitStatus = acpUnset,
    Object? size = acpUnset,
    Object? capabilities = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalUpdate(
    terminalId: terminalId ?? this.terminalId,
    command: identical(command, acpUnset) ? this.command : command as String?,
    cwd: identical(cwd, acpUnset) ? this.cwd : cwd as AbsolutePath?,
    output: identical(output, acpUnset)
        ? this.output
        : output as TerminalOutput?,
    exitStatus: identical(exitStatus, acpUnset)
        ? this.exitStatus
        : exitStatus as TerminalExitStatus?,
    size: identical(size, acpUnset) ? this.size : size as TerminalSize?,
    capabilities: identical(capabilities, acpUnset)
        ? this.capabilities
        : capabilities as TerminalCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalUpdate &&
          AcpJson.deepEquals(other.terminalId, terminalId) &&
          AcpJson.deepEquals(other.command, command) &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(other.output, output) &&
          AcpJson.deepEquals(other.exitStatus, exitStatus) &&
          AcpJson.deepEquals(other.size, size) &&
          AcpJson.deepEquals(other.capabilities, capabilities) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(terminalId),
    AcpJson.deepHash(command),
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(output),
    AcpJson.deepHash(exitStatus),
    AcpJson.deepHash(size),
    AcpJson.deepHash(capabilities),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'TerminalUpdate(terminalId: $terminalId, command: $command, cwd: $cwd, output: $output, exitStatus: $exitStatus, size: $size, capabilities: $capabilities, meta: $meta)';
}

/// All text that was typed after the command name is provided as input.
final class TextCommandInput {
  const TextCommandInput({
    required this.hint,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TextCommandInput.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TextCommandInput _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TextCommandInput(
    hint: AcpJson.readRequired<String>(
      map,
      'hint',
      AcpJson.expectString,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'hint', '_meta'};

  /// Plain-text hint about the input the command expects. The Client can display it
  /// when the user hasn't provided input yet.
  final String hint;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'hint': hint,
    if (meta != null) '_meta': meta!,
  };

  TextCommandInput copyWith({
    String? hint,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TextCommandInput(
    hint: hint ?? this.hint,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextCommandInput &&
          AcpJson.deepEquals(other.hint, hint) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(hint),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'TextCommandInput(hint: $hint, meta: $meta)';
}

/// Text provided to or from an LLM.
final class TextContent {
  const TextContent({
    required this.text,
    this.annotations,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TextContent.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TextContent _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TextContent(
    text: AcpJson.readRequired<String>(
      map,
      'text',
      AcpJson.expectString,
      parentPath: path,
    ),
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'text',
    'annotations',
    '_meta',
  };

  /// Text payload carried by this content block. It may be plain text or Markdown.
  final String text;

  /// Optional annotations that help Clients decide how to display or route this content.
  ///
  /// Omitted and `null` are equivalent and mean no annotations are provided.
  final Annotations? annotations;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'text': text,
    if (annotations != null) 'annotations': annotations!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  TextContent copyWith({
    String? text,
    Object? annotations = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TextContent(
    text: text ?? this.text,
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextContent &&
          AcpJson.deepEquals(other.text, text) &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(text),
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'TextContent(text: $text, annotations: $annotations, meta: $meta)';
}

/// Text-based resource contents.
final class TextResourceContents {
  const TextResourceContents({
    required this.text,
    required this.uri,
    this.mimeType,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TextResourceContents.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TextResourceContents _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TextResourceContents(
    text: AcpJson.readRequired<String>(
      map,
      'text',
      AcpJson.expectString,
      parentPath: path,
    ),
    uri: AcpJson.readRequired<String>(
      map,
      'uri',
      AcpJson.expectString,
      parentPath: path,
    ),
    mimeType: AcpJson.readOptional<MediaType>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'text',
    'uri',
    'mimeType',
    '_meta',
  };

  /// The contents of the resource. Its `mimeType`, when provided, describes the format.
  final String text;

  /// URI associated with this resource or media payload.
  final String uri;

  /// MIME type describing the encoded media payload.
  ///
  /// Omitted and `null` are equivalent and mean the MIME type is not specified.
  final MediaType? mimeType;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'text': text,
    'uri': uri,
    if (mimeType != null) 'mimeType': mimeType!,
    if (meta != null) '_meta': meta!,
  };

  TextResourceContents copyWith({
    String? text,
    String? uri,
    Object? mimeType = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TextResourceContents(
    text: text ?? this.text,
    uri: uri ?? this.uri,
    mimeType: identical(mimeType, acpUnset)
        ? this.mimeType
        : mimeType as MediaType?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextResourceContents &&
          AcpJson.deepEquals(other.text, text) &&
          AcpJson.deepEquals(other.uri, uri) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(text),
    AcpJson.deepHash(uri),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'TextResourceContents(text: $text, uri: $uri, mimeType: $mimeType, meta: $meta)';
}

/// Titled multi-select items use `anyOf` and omit `type`.
final class TitledMultiSelectItems {
  const TitledMultiSelectItems({
    required this.anyOf,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TitledMultiSelectItems.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TitledMultiSelectItems _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TitledMultiSelectItems(
    anyOf: AcpJson.readRequired<List<EnumOption>>(
      map,
      'anyOf',
      (v, p) => AcpJson.expectList<EnumOption>(v, EnumOption.fromJson, path: p),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'anyOf', '_meta'};

  /// Titled enum options. Must contain at least one option.
  final List<EnumOption> anyOf;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'anyOf': anyOf.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  TitledMultiSelectItems copyWith({
    List<EnumOption>? anyOf,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TitledMultiSelectItems(
    anyOf: anyOf ?? this.anyOf,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TitledMultiSelectItems &&
          AcpJson.deepEquals(other.anyOf, anyOf) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(anyOf),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'TitledMultiSelectItems(anyOf: $anyOf, meta: $meta)';
}

/// Capability to cancel a tool call with `tool_call/cancel`.
///
/// Supplying `{}` advertises support. An omitted or `null` `cancel` does not.
final class ToolCallCancelCapabilities {
  const ToolCallCancelCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ToolCallCancelCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ToolCallCancelCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ToolCallCancelCapabilities(
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'_meta'};

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ToolCallCancelCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ToolCallCancelCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallCancelCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ToolCallCancelCapabilities(meta: $meta)';
}

/// Client-initiated controls a tool call currently supports.
///
/// See protocol docs: [Cancelling Tool Calls](https://agentclientprotocol.com/protocol/v2/tool-calls#cancelling-tool-calls)
final class ToolCallCapabilities {
  const ToolCallCapabilities({
    this.cancel,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ToolCallCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ToolCallCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ToolCallCapabilities(
    cancel: AcpJson.readOptional<ToolCallCancelCapabilities>(
      map,
      'cancel',
      ToolCallCancelCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'cancel', '_meta'};

  /// Permits the Client to cancel this tool call with `tool_call/cancel`.
  ///
  /// Omitted and `null` are equivalent and mean unsupported. An object (including `{}`)
  /// means supported. Agents SHOULD stop advertising it once the tool call reaches a final status.
  final ToolCallCancelCapabilities? cancel;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (cancel != null) 'cancel': cancel!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ToolCallCapabilities copyWith({
    Object? cancel = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ToolCallCapabilities(
    cancel: identical(cancel, acpUnset)
        ? this.cancel
        : cancel as ToolCallCancelCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallCapabilities &&
          AcpJson.deepEquals(other.cancel, cancel) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cancel),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'ToolCallCapabilities(cancel: $cancel, meta: $meta)';
}

/// Content produced by a tool call.
///
/// Tool calls can produce different types of content including standard
/// content blocks (text, images), file diffs, or display-only terminals.
///
/// See protocol docs: [Content](https://agentclientprotocol.com/protocol/v2/tool-calls#content)
sealed class ToolCallContent {
  const ToolCallContent();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory ToolCallContent.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'content':
        return ToolCallContentContent.fromJson(map, path);
      case 'diff':
        return ToolCallContentDiff.fromJson(map, path);
      case 'terminal':
        return ToolCallContentTerminal.fromJson(map, path);
      case 'session':
        return ToolCallContentSession.fromJson(map, path);
      default:
        return ToolCallContentUnknown.fromJson(map, path);
    }
  }
}

/// Standard content block (text, images, resources).
final class ToolCallContentContent extends ToolCallContent {
  const ToolCallContentContent(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ToolCallContentContent.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ToolCallContentContent(
      Content._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final Content value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'content';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'content',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallContentContent &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ToolCallContentContent(value: $value, extra: $extra)';
}

/// File modification shown as a diff.
final class ToolCallContentDiff extends ToolCallContent {
  const ToolCallContentDiff(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ToolCallContentDiff.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ToolCallContentDiff(Diff._fromMap(map, path, _delegatedOmitKeys));
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final Diff value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'diff';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'diff',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallContentDiff &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ToolCallContentDiff(value: $value, extra: $extra)';
}

/// A display-only reference to an Agent-owned terminal.
final class ToolCallContentTerminal extends ToolCallContent {
  const ToolCallContentTerminal(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ToolCallContentTerminal.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ToolCallContentTerminal(
      Terminal._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final Terminal value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'terminal';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'terminal',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallContentTerminal &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ToolCallContentTerminal(value: $value, extra: $extra)';
}

/// A display-only reference to another session, such as a subagent.
final class ToolCallContentSession extends ToolCallContent {
  const ToolCallContentSession(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory ToolCallContentSession.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ToolCallContentSession(
      SessionReference._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final SessionReference value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'session';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'session',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallContentSession &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'ToolCallContentSession(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [ToolCallContent] variants.
final class ToolCallContentUnknown extends ToolCallContent {
  const ToolCallContentUnknown({this.discriminator, required this.rawJson});

  factory ToolCallContentUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return ToolCallContentUnknown(
      discriminator: rawTag is String ? rawTag : null,
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  @override
  final String? discriminator;
  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallContentUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'ToolCallContentUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// A streamed item of tool-call content.
///
/// Tool-call content chunks append one `ToolCallContent` item to the current
/// content for the matching `toolCallId`. Agents can send a `tool_call_update`
/// with `content` when they need to replace the whole content collection
/// instead.
final class ToolCallContentChunk {
  const ToolCallContentChunk({
    required this.toolCallId,
    required this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ToolCallContentChunk.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ToolCallContentChunk _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ToolCallContentChunk(
    toolCallId: AcpJson.readRequired<ToolCallId>(
      map,
      'toolCallId',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readRequired<ToolCallContent>(
      map,
      'content',
      ToolCallContent.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'toolCallId',
    'content',
    '_meta',
  };

  /// The ID of the tool call this content belongs to.
  final ToolCallId toolCallId;

  /// A single item of content produced by the tool call.
  final ToolCallContent content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  /// This metadata is scoped to the chunk and does not patch stored metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'toolCallId': toolCallId,
    'content': content.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ToolCallContentChunk copyWith({
    ToolCallId? toolCallId,
    ToolCallContent? content,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ToolCallContentChunk(
    toolCallId: toolCallId ?? this.toolCallId,
    content: content ?? this.content,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallContentChunk &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ToolCallContentChunk(toolCallId: $toolCallId, content: $content, meta: $meta)';
}

/// Unique identifier for a tool call within a session.
typedef ToolCallId = String;

/// A file location being accessed or modified by a tool.
///
/// Enables Clients to implement "follow-along" features that track
/// which files the Agent is working with in real-time.
///
/// See protocol docs: [Following the Agent](https://agentclientprotocol.com/protocol/v2/tool-calls#following-the-agent)
final class ToolCallLocation {
  const ToolCallLocation({
    required this.path,
    this.line,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ToolCallLocation.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ToolCallLocation _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ToolCallLocation(
    path: AcpJson.readRequired<AbsolutePath>(
      map,
      'path',
      AcpJson.expectString,
      parentPath: path,
    ),
    line: AcpJson.readOptional<int>(
      map,
      'line',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'path', 'line', '_meta'};

  /// The absolute file path being accessed or modified.
  final AbsolutePath path;

  /// Optional 1-based line number within the file. Omitted and `null` are equivalent and
  /// mean no specific line. `0` is invalid.
  final int? line;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'path': path,
    if (line != null) 'line': line!,
    if (meta != null) '_meta': meta!,
  };

  ToolCallLocation copyWith({
    AbsolutePath? path,
    Object? line = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ToolCallLocation(
    path: path ?? this.path,
    line: identical(line, acpUnset) ? this.line : line as int?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallLocation &&
          AcpJson.deepEquals(other.path, path) &&
          AcpJson.deepEquals(other.line, line) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(path),
    AcpJson.deepHash(line),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ToolCallLocation(path: $path, line: $line, meta: $meta)';
}

/// Permission request details for a tool call.
final class ToolCallPermissionSubject {
  const ToolCallPermissionSubject({
    required this.toolCall,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ToolCallPermissionSubject.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ToolCallPermissionSubject _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ToolCallPermissionSubject(
    toolCall: AcpJson.readRequired<ToolCallUpdate>(
      map,
      'toolCall',
      ToolCallUpdate.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'toolCall', '_meta'};

  /// Details about the tool call requiring permission.
  ///
  /// Clients apply this to their stored tool call exactly like a `tool_call_update`
  /// notification, in the order it was received, before showing the prompt. A first-seen
  /// `toolCallId` creates the tool call.
  final ToolCallUpdate toolCall;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'toolCall': toolCall.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ToolCallPermissionSubject copyWith({
    ToolCallUpdate? toolCall,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ToolCallPermissionSubject(
    toolCall: toolCall ?? this.toolCall,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallPermissionSubject &&
          AcpJson.deepEquals(other.toolCall, toolCall) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(toolCall),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ToolCallPermissionSubject(toolCall: $toolCall, meta: $meta)';
}

/// Execution status of a tool call.
///
/// Tool calls progress through different statuses during their lifecycle.
///
/// See protocol docs: [Status](https://agentclientprotocol.com/protocol/v2/tool-calls#status)
extension type const ToolCallStatus(String value) {
  factory ToolCallStatus.fromJson(Object? json, [String path = r'$']) =>
      ToolCallStatus(AcpJson.expectString(json, path));

  /// The tool call hasn't started running yet, for example because its input is
  /// streaming, it is awaiting approval, or it is scheduled to run later.
  static const ToolCallStatus pending = ToolCallStatus('pending');

  /// The tool call is currently running.
  static const ToolCallStatus inProgress = ToolCallStatus('in_progress');

  /// The tool call has started, is not running now, and will not continue until
  /// something resumes it. It may return to `in_progress` any number of times.
  static const ToolCallStatus paused = ToolCallStatus('paused');

  /// The tool call completed successfully.
  static const ToolCallStatus completed = ToolCallStatus('completed');

  /// The tool call failed with an error.
  static const ToolCallStatus failed = ToolCallStatus('failed');

  /// The tool call was cancelled before it completed.
  static const ToolCallStatus cancelled = ToolCallStatus('cancelled');

  /// All specification-defined values for [ToolCallStatus].
  static const List<ToolCallStatus> values = <ToolCallStatus>[
    pending,
    inProgress,
    paused,
    completed,
    failed,
    cancelled,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Represents an upsert for a tool call that the language model has requested.
///
/// Tool calls are actions that the Agent executes on behalf of the language model,
/// such as reading files, executing code, or fetching data from external sources.
///
/// Only `toolCallId` is required. Other fields have patch semantics:
/// omitted fields leave the existing tool call value unchanged, `null` clears or
/// unsets the value, and concrete values replace the previous value. For
/// collection fields, concrete arrays replace the previous collection, and both
/// `null` and `[]` clear the collection. A concrete `_meta` object instead
/// patches the stored metadata by top-level key. When a Client receives a tool
/// call ID it has not seen before, omitted fields start at their protocol defaults.
///
/// See protocol docs: [Tool Calls](https://agentclientprotocol.com/protocol/v2/tool-calls)
final class ToolCallUpdate {
  const ToolCallUpdate({
    required this.toolCallId,
    this.name,
    this.title,
    this.kind,
    this.status,
    this.content,
    this.locations,
    this.rawInput,
    this.rawOutput,
    this.capabilities,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ToolCallUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ToolCallUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ToolCallUpdate(
    toolCallId: AcpJson.readRequired<ToolCallId>(
      map,
      'toolCallId',
      AcpJson.expectString,
      parentPath: path,
    ),
    name: AcpJson.readOptional<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    kind: AcpJson.readOptional<ToolKind>(
      map,
      'kind',
      ToolKind.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    status: AcpJson.readOptional<ToolCallStatus>(
      map,
      'status',
      ToolCallStatus.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    content: AcpJson.readOptional<List<ToolCallContent>>(
      map,
      'content',
      (v, p) => AcpJson.expectList<ToolCallContent>(
        v,
        ToolCallContent.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    locations: AcpJson.readOptional<List<ToolCallLocation>>(
      map,
      'locations',
      (v, p) => AcpJson.expectList<ToolCallLocation>(
        v,
        ToolCallLocation.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    rawInput: map['rawInput'],
    rawOutput: map['rawOutput'],
    capabilities: AcpJson.readOptional<ToolCallCapabilities>(
      map,
      'capabilities',
      ToolCallCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'toolCallId',
    'name',
    'title',
    'kind',
    'status',
    'content',
    'locations',
    'rawInput',
    'rawOutput',
    'capabilities',
    '_meta',
  };

  /// Unique identifier for this tool call within the session.
  final ToolCallId toolCallId;

  /// Programmatic name of the tool being invoked.
  ///
  /// This field is optional and has patch semantics. Omission means no
  /// change, `null` clears the name, and a string replaces it. For a tool
  /// call ID the Client has not seen before, omission or `null` means that no
  /// tool name is available.
  final String? name;

  /// Human-readable plain-text title describing what the tool is doing.
  ///
  /// Omission leaves the title unchanged, `null` unsets it, and a string replaces it.
  /// A new tool call starts without a title.
  final String? title;

  /// The category of tool being invoked.
  /// Helps Clients choose appropriate icons and UI treatment.
  ///
  /// Omission leaves the kind unchanged, `null` resets it to `other`, and a value replaces it.
  /// A new tool call starts as `other`.
  final ToolKind? kind;

  /// Current execution status of the tool call.
  ///
  /// Omission leaves the status unchanged, `null` resets it to `pending`, and a value
  /// replaces it. A new tool call starts as `pending`. Agents do not move a tool call
  /// back to `pending` once it has another status.
  final ToolCallStatus? status;

  /// Content produced by the tool call.
  final List<ToolCallContent>? content;

  /// File locations affected by this tool call.
  /// Enables "follow-along" features in Clients.
  final List<ToolCallLocation>? locations;

  /// Raw input parameters sent to the tool.
  final Object? rawInput;

  /// Raw output returned by the tool.
  final Object? rawOutput;

  /// Client-initiated controls this tool call currently supports, such as cancellation.
  ///
  /// Omission leaves the capabilities unchanged, `null` clears them, and an object replaces
  /// the whole previous value. A new tool call starts with none.
  final ToolCallCapabilities? capabilities;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'toolCallId': toolCallId,
    if (name != null) 'name': name!,
    if (title != null) 'title': title!,
    if (kind != null) 'kind': kind!.toJson(),
    if (status != null) 'status': status!.toJson(),
    if (content != null)
      'content': content!.map<Object?>((item) => item.toJson()).toList(),
    if (locations != null)
      'locations': locations!.map<Object?>((item) => item.toJson()).toList(),
    if (rawInput != null) 'rawInput': rawInput!,
    if (rawOutput != null) 'rawOutput': rawOutput!,
    if (capabilities != null) 'capabilities': capabilities!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ToolCallUpdate copyWith({
    ToolCallId? toolCallId,
    Object? name = acpUnset,
    Object? title = acpUnset,
    Object? kind = acpUnset,
    Object? status = acpUnset,
    Object? content = acpUnset,
    Object? locations = acpUnset,
    Object? rawInput = acpUnset,
    Object? rawOutput = acpUnset,
    Object? capabilities = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ToolCallUpdate(
    toolCallId: toolCallId ?? this.toolCallId,
    name: identical(name, acpUnset) ? this.name : name as String?,
    title: identical(title, acpUnset) ? this.title : title as String?,
    kind: identical(kind, acpUnset) ? this.kind : kind as ToolKind?,
    status: identical(status, acpUnset)
        ? this.status
        : status as ToolCallStatus?,
    content: identical(content, acpUnset)
        ? this.content
        : content as List<ToolCallContent>?,
    locations: identical(locations, acpUnset)
        ? this.locations
        : locations as List<ToolCallLocation>?,
    rawInput: identical(rawInput, acpUnset)
        ? this.rawInput
        : rawInput as Object?,
    rawOutput: identical(rawOutput, acpUnset)
        ? this.rawOutput
        : rawOutput as Object?,
    capabilities: identical(capabilities, acpUnset)
        ? this.capabilities
        : capabilities as ToolCallCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallUpdate &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.kind, kind) &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.locations, locations) &&
          AcpJson.deepEquals(other.rawInput, rawInput) &&
          AcpJson.deepEquals(other.rawOutput, rawOutput) &&
          AcpJson.deepEquals(other.capabilities, capabilities) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(name),
    AcpJson.deepHash(title),
    AcpJson.deepHash(kind),
    AcpJson.deepHash(status),
    AcpJson.deepHash(content),
    AcpJson.deepHash(locations),
    AcpJson.deepHash(rawInput),
    AcpJson.deepHash(rawOutput),
    AcpJson.deepHash(capabilities),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ToolCallUpdate(toolCallId: $toolCallId, name: $name, title: $title, kind: $kind, status: $status, content: $content, locations: $locations, rawInput: $rawInput, rawOutput: $rawOutput, capabilities: $capabilities, meta: $meta)';
}

/// Categories of tools that can be invoked.
///
/// Tool kinds help Clients choose appropriate icons and optimize how they
/// display tool execution progress.
///
/// See protocol docs: [Reporting](https://agentclientprotocol.com/protocol/v2/tool-calls#reporting)
extension type const ToolKind(String value) {
  factory ToolKind.fromJson(Object? json, [String path = r'$']) =>
      ToolKind(AcpJson.expectString(json, path));

  /// Reading files or data.
  static const ToolKind read = ToolKind('read');

  /// Modifying files or content.
  static const ToolKind edit = ToolKind('edit');

  /// Removing files or data.
  static const ToolKind delete = ToolKind('delete');

  /// Moving or renaming files.
  static const ToolKind move = ToolKind('move');

  /// Searching for information.
  static const ToolKind search = ToolKind('search');

  /// Running commands or code.
  static const ToolKind execute = ToolKind('execute');

  /// Internal reasoning or planning.
  static const ToolKind think = ToolKind('think');

  /// Retrieving external data.
  static const ToolKind fetch = ToolKind('fetch');

  /// Changing the session's mode, a [config option](https://agentclientprotocol.com/protocol/v2/session-config-options) with the `mode` category.
  static const ToolKind switchMode = ToolKind('switch_mode');

  /// Other tool types (default).
  static const ToolKind other = ToolKind('other');

  /// All specification-defined values for [ToolKind].
  static const List<ToolKind> values = <ToolKind>[
    read,
    edit,
    delete,
    move,
    search,
    execute,
    think,
    fetch,
    switchMode,
    other,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// The Agent cannot currently determine foreground activity.
///
/// The Agent MUST report this when it can no longer observe the session's
/// foreground work. Silence alone is not lost observability. The Client MUST
/// stop presenting the previous state as confirmed current activity, but MAY
/// retain it as last known. A later state replaces this snapshot normally.
///
/// This is not a task outcome or session closure. It does not cancel work, resolve
/// pending requests, or revoke capabilities. If a control is no longer available,
/// the Agent updates the capabilities explicitly. Unfinished tool calls and
/// terminals stay as last reported. The Agent MUST NOT invent a final status
/// for them, and Clients MUST NOT present them as confirmed live activity.
final class UnknownStateUpdate {
  const UnknownStateUpdate({
    this.background,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory UnknownStateUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static UnknownStateUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UnknownStateUpdate(
    background: AcpJson.readOptional<List<BackgroundWork>>(
      map,
      'background',
      (v, p) => AcpJson.expectList<BackgroundWork>(
        v,
        BackgroundWork.fromJson,
        path: p,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'background', '_meta'};

  /// Work running independently of foreground work, as a complete snapshot.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting
  /// background work, not that nothing is running. `[]` means no background work is
  /// running. An Agent that reports background work MUST include it on every state
  /// update for the session.
  ///
  /// See protocol docs: [Background Work](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#background-work)
  final List<BackgroundWork>? background;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (background != null)
      'background': background!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  UnknownStateUpdate copyWith({
    Object? background = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UnknownStateUpdate(
    background: identical(background, acpUnset)
        ? this.background
        : background as List<BackgroundWork>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnknownStateUpdate &&
          AcpJson.deepEquals(other.background, background) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(background),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'UnknownStateUpdate(background: $background, meta: $meta)';
}

/// Data for the `-32022` (Unsupported protocol version) error.
///
/// See protocol docs: [Version Negotiation](https://agentclientprotocol.com/protocol/v2/initialization#version-negotiation)
final class UnsupportedProtocolVersionErrorData {
  const UnsupportedProtocolVersionErrorData({
    required this.requested,
    required this.supported,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory UnsupportedProtocolVersionErrorData.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static UnsupportedProtocolVersionErrorData _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UnsupportedProtocolVersionErrorData(
    requested: AcpJson.readRequired<ProtocolVersion>(
      map,
      'requested',
      AcpJson.expectInt,
      parentPath: path,
    ),
    supported: AcpJson.readRequired<List<ProtocolVersion>>(
      map,
      'supported',
      (v, p) =>
          AcpJson.expectList<ProtocolVersion>(v, AcpJson.expectInt, path: p),
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'requested',
    'supported',
    '_meta',
  };

  /// The protocol version the Client requested.
  final ProtocolVersion requested;

  /// The protocol versions the Agent supports.
  final List<ProtocolVersion> supported;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'requested': requested,
    'supported': supported,
    if (meta != null) '_meta': meta!,
  };

  UnsupportedProtocolVersionErrorData copyWith({
    ProtocolVersion? requested,
    List<ProtocolVersion>? supported,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UnsupportedProtocolVersionErrorData(
    requested: requested ?? this.requested,
    supported: supported ?? this.supported,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnsupportedProtocolVersionErrorData &&
          AcpJson.deepEquals(other.requested, requested) &&
          AcpJson.deepEquals(other.supported, supported) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(requested),
    AcpJson.deepHash(supported),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'UnsupportedProtocolVersionErrorData(requested: $requested, supported: $supported, meta: $meta)';
}

/// Notification containing a session update from the Agent.
///
/// Agents can send session updates at any point while the session exists.
///
/// See protocol docs: [Agent Reports Output](https://agentclientprotocol.com/protocol/v2/prompt-lifecycle#3-agent-reports-output)
final class UpdateSessionNotification {
  const UpdateSessionNotification({
    required this.sessionId,
    required this.update,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory UpdateSessionNotification.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static UpdateSessionNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UpdateSessionNotification(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    update: AcpJson.readRequired<SessionUpdate>(
      map,
      'update',
      SessionUpdate.fromJson,
      parentPath: path,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'sessionId',
    'update',
    '_meta',
  };

  /// The ID of the session this update pertains to.
  final SessionId sessionId;

  /// The actual update content.
  final SessionUpdate update;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v2/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'update': update.toJson(),
    if (meta != null) '_meta': meta!,
  };

  UpdateSessionNotification copyWith({
    SessionId? sessionId,
    SessionUpdate? update,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UpdateSessionNotification(
    sessionId: sessionId ?? this.sessionId,
    update: update ?? this.update,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UpdateSessionNotification &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.update, update) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(update),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'UpdateSessionNotification(sessionId: $sessionId, update: $update, meta: $meta)';
}

/// Context window and cost update for a session.
///
/// Omitted fields leave the last reported values unchanged. `null` clears the
/// corresponding value. A concrete `_meta` object patches the stored metadata by
/// top-level key.
final class UsageUpdate {
  const UsageUpdate({
    this.used,
    this.size,
    this.cost,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory UsageUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static UsageUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UsageUpdate(
    used: AcpJson.readOptional<int>(
      map,
      'used',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: false,
    ),
    size: AcpJson.readOptional<int>(
      map,
      'size',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: false,
    ),
    cost: AcpJson.readOptional<Cost>(
      map,
      'cost',
      Cost.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'used',
    'size',
    'cost',
    '_meta',
  };

  /// Tokens currently in context.
  ///
  /// Omitted leaves the last reported value unchanged. `null` clears it. A value replaces it.
  final int? used;

  /// Total context window size in tokens.
  ///
  /// Omitted leaves the last reported size unchanged. `null` clears it. A value replaces it.
  final int? size;

  /// Cumulative session cost.
  ///
  /// Omitted leaves the last reported cost unchanged. `null` clears it. A value replaces it.
  final Cost? cost;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (used != null) 'used': used!,
    if (size != null) 'size': size!,
    if (cost != null) 'cost': cost!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  UsageUpdate copyWith({
    Object? used = acpUnset,
    Object? size = acpUnset,
    Object? cost = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UsageUpdate(
    used: identical(used, acpUnset) ? this.used : used as int?,
    size: identical(size, acpUnset) ? this.size : size as int?,
    cost: identical(cost, acpUnset) ? this.cost : cost as Cost?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsageUpdate &&
          AcpJson.deepEquals(other.used, used) &&
          AcpJson.deepEquals(other.size, size) &&
          AcpJson.deepEquals(other.cost, cost) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(used),
    AcpJson.deepHash(size),
    AcpJson.deepHash(cost),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'UsageUpdate(used: $used, size: $size, cost: $cost, meta: $meta)';
}

/// A user message upsert.
///
/// Only `messageId` is required. `content` has patch semantics:
/// an omitted field leaves existing message content unchanged, `null` clears the
/// value, and a concrete array replaces the previous value. For a new
/// `messageId`, omitted `content` starts empty. `content` is replaced as a
/// whole array. Send `[]` or `null` to clear it.
///
/// Message updates and chunks are applied in the order they are received. When
/// a `user_message` update includes `content`, that array replaces any content
/// previously accumulated for the message, including content from earlier
/// chunks. Later chunks with the same `messageId` append to the current
/// content.
final class UserMessage {
  const UserMessage({
    required this.messageId,
    this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory UserMessage.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static UserMessage _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UserMessage(
    messageId: AcpJson.readRequired<MessageId>(
      map,
      'messageId',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readOptional<List<ContentBlock>>(
      map,
      'content',
      (v, p) => AcpJson.expectList<ContentBlock>(
        v,
        ContentBlock.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
      defaultOnError: true,
    ),
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'messageId',
    'content',
    '_meta',
  };

  /// A unique identifier for the message.
  final MessageId messageId;

  /// Complete replacement content for this message.
  final List<ContentBlock>? content;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted leaves the stored metadata unchanged. `null`
  /// clears it. An object patches the stored metadata by top-level key: keys it omits are
  /// unchanged, a key set to `null` is removed, and any other value replaces that key's
  /// stored value without merging nested objects. Beyond this patch rule, implementations
  /// MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Metadata Patches](https://agentclientprotocol.com/protocol/v2/extensibility#metadata-patches)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'messageId': messageId,
    if (content != null)
      'content': content!.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  UserMessage copyWith({
    MessageId? messageId,
    Object? content = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UserMessage(
    messageId: messageId ?? this.messageId,
    content: identical(content, acpUnset)
        ? this.content
        : content as List<ContentBlock>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserMessage &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'UserMessage(messageId: $messageId, content: $content, meta: $meta)';
}
