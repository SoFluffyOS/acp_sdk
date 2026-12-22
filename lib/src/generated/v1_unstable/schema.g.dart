// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source: agentclientprotocol/agent-client-protocol @ schema-v1.39.1 (unstable)
// ignore_for_file: lines_longer_than_80_chars, unused_element,
// ignore_for_file: unnecessary_cast, avoid_catching_errors,
// ignore_for_file: prefer_const_constructors, non_constant_identifier_names,
// ignore_for_file: unnecessary_lambdas, use_null_aware_elements

library;

import '../../runtime/exceptions.dart';
import '../../runtime/json_utils.dart';

/// Authentication-related capabilities supported by the agent.
final class AgentAuthCapabilities {
  const AgentAuthCapabilities({
    this.status,
    this.logout,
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
    logout: AcpJson.readOptional<LogoutCapabilities>(
      map,
      'logout',
      LogoutCapabilities.fromJson,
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

  static const Set<String> _knownKeys = <String>{'status', 'logout', '_meta'};

  /// Whether the Agent supports the `auth/status` method.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports the `auth/status` method and can send
  /// `auth/status_update` notifications.
  final AuthStatusCapabilities? status;

  /// Whether the agent supports the logout method.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports the logout method.
  final LogoutCapabilities? logout;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (status != null) 'status': status!.toJson(),
    if (logout != null) 'logout': logout!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  AgentAuthCapabilities copyWith({
    Object? status = acpUnset,
    Object? logout = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AgentAuthCapabilities(
    status: identical(status, acpUnset)
        ? this.status
        : status as AuthStatusCapabilities?,
    logout: identical(logout, acpUnset)
        ? this.logout
        : logout as LogoutCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentAuthCapabilities &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.logout, logout) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(status),
    AcpJson.deepHash(logout),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AgentAuthCapabilities(status: $status, logout: $logout, meta: $meta)';
}

/// Capabilities supported by the agent.
///
/// Advertised during initialization to inform the client about
/// available features and content types.
///
/// See protocol docs: [Agent Capabilities](https://agentclientprotocol.com/protocol/v1/draft/initialization#agent-capabilities)
final class AgentCapabilities {
  const AgentCapabilities({
    this.loadSession = false,
    this.promptCapabilities = const PromptCapabilities(),
    this.mcpCapabilities = const McpCapabilities(),
    this.sessionCapabilities = const SessionCapabilities(),
    this.auth = const AgentAuthCapabilities(),
    this.providers,
    this.quota,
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
    loadSession: AcpJson.readWithDefault<bool>(
      map,
      'loadSession',
      AcpJson.expectBool,
      () => false,
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    promptCapabilities: AcpJson.readWithDefault<PromptCapabilities>(
      map,
      'promptCapabilities',
      PromptCapabilities.fromJson,
      () => const PromptCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    mcpCapabilities: AcpJson.readWithDefault<McpCapabilities>(
      map,
      'mcpCapabilities',
      McpCapabilities.fromJson,
      () => const McpCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    sessionCapabilities: AcpJson.readWithDefault<SessionCapabilities>(
      map,
      'sessionCapabilities',
      SessionCapabilities.fromJson,
      () => const SessionCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    auth: AcpJson.readWithDefault<AgentAuthCapabilities>(
      map,
      'auth',
      AgentAuthCapabilities.fromJson,
      () => const AgentAuthCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    providers: AcpJson.readOptional<ProvidersCapabilities>(
      map,
      'providers',
      ProvidersCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    quota: AcpJson.readOptional<QuotaCapabilities>(
      map,
      'quota',
      QuotaCapabilities.fromJson,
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
    'loadSession',
    'promptCapabilities',
    'mcpCapabilities',
    'sessionCapabilities',
    'auth',
    'providers',
    'quota',
    '_meta',
  };

  /// Whether the agent supports `session/load`.
  final bool loadSession;

  /// Prompt capabilities supported by the agent.
  final PromptCapabilities promptCapabilities;

  /// MCP capabilities supported by the agent.
  final McpCapabilities mcpCapabilities;

  /// Session lifecycle and prompt capabilities advertised by the agent.
  final SessionCapabilities sessionCapabilities;

  /// Authentication-related capabilities supported by the agent.
  final AgentAuthCapabilities auth;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Provider configuration capabilities supported by the agent.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports provider configuration methods.
  final ProvidersCapabilities? providers;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Quota capabilities supported by the Agent.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports the `quota/status` method and can send
  /// `quota/status_update` notifications.
  final QuotaCapabilities? quota;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'loadSession': loadSession,
    'promptCapabilities': promptCapabilities.toJson(),
    'mcpCapabilities': mcpCapabilities.toJson(),
    'sessionCapabilities': sessionCapabilities.toJson(),
    'auth': auth.toJson(),
    if (providers != null) 'providers': providers!.toJson(),
    if (quota != null) 'quota': quota!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  AgentCapabilities copyWith({
    bool? loadSession,
    PromptCapabilities? promptCapabilities,
    McpCapabilities? mcpCapabilities,
    SessionCapabilities? sessionCapabilities,
    AgentAuthCapabilities? auth,
    Object? providers = acpUnset,
    Object? quota = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AgentCapabilities(
    loadSession: loadSession ?? this.loadSession,
    promptCapabilities: promptCapabilities ?? this.promptCapabilities,
    mcpCapabilities: mcpCapabilities ?? this.mcpCapabilities,
    sessionCapabilities: sessionCapabilities ?? this.sessionCapabilities,
    auth: auth ?? this.auth,
    providers: identical(providers, acpUnset)
        ? this.providers
        : providers as ProvidersCapabilities?,
    quota: identical(quota, acpUnset)
        ? this.quota
        : quota as QuotaCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgentCapabilities &&
          AcpJson.deepEquals(other.loadSession, loadSession) &&
          AcpJson.deepEquals(other.promptCapabilities, promptCapabilities) &&
          AcpJson.deepEquals(other.mcpCapabilities, mcpCapabilities) &&
          AcpJson.deepEquals(other.sessionCapabilities, sessionCapabilities) &&
          AcpJson.deepEquals(other.auth, auth) &&
          AcpJson.deepEquals(other.providers, providers) &&
          AcpJson.deepEquals(other.quota, quota) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(loadSession),
    AcpJson.deepHash(promptCapabilities),
    AcpJson.deepHash(mcpCapabilities),
    AcpJson.deepHash(sessionCapabilities),
    AcpJson.deepHash(auth),
    AcpJson.deepHash(providers),
    AcpJson.deepHash(quota),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AgentCapabilities(loadSession: $loadSession, promptCapabilities: $promptCapabilities, mcpCapabilities: $mcpCapabilities, sessionCapabilities: $sessionCapabilities, auth: $auth, providers: $providers, quota: $quota, meta: $meta)';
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
    required this.id,
    required this.error,
    this.extra = const <String, Object?>{},
  });

  factory AgentResponseError.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return AgentResponseError(
      id: AcpJson.readRequired<RequestId>(
        map,
        'id',
        RequestId.fromJson,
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
  final RequestId id;

  /// Method-specific error data.
  final Error error;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id.toJson(),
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

/// Optional annotations for the client. The client can use annotations to inform how objects are used or displayed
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
  final List<Role>? audience;

  /// Timestamp indicating when the underlying resource was last modified.
  final String? lastModified;

  /// Relative importance of this content when clients choose what to surface.
  final double? priority;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for archiving a session.
///
/// Only available if the Agent supports the `sessionCapabilities.archive` capability.
///
/// Archiving hides the session from default `session/list` results. It keeps the session ID
/// and saved history. If the session is active, the Agent MUST cancel any ongoing work and
/// free the session's resources as if `session/close` had been called, then archive it.
/// Archiving an archived session succeeds. A session that does not exist gets `-32002`.
final class ArchiveSessionRequest {
  const ArchiveSessionRequest({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ArchiveSessionRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ArchiveSessionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ArchiveSessionRequest(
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

  /// The ID of the session to archive.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  ArchiveSessionRequest copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ArchiveSessionRequest(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArchiveSessionRequest &&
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
      'ArchiveSessionRequest(sessionId: $sessionId, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Response from archiving a session.
final class ArchiveSessionResponse {
  const ArchiveSessionResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ArchiveSessionResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ArchiveSessionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ArchiveSessionResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ArchiveSessionResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ArchiveSessionResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArchiveSessionResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ArchiveSessionResponse(meta: $meta)';
}

/// Audio provided to or from an LLM.
final class AudioContent {
  const AudioContent({
    this.annotations,
    required this.data,
    required this.mimeType,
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
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    data: AcpJson.readRequired<String>(
      map,
      'data',
      AcpJson.expectString,
      parentPath: path,
    ),
    mimeType: AcpJson.readRequired<String>(
      map,
      'mimeType',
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
    'annotations',
    'data',
    'mimeType',
    '_meta',
  };

  /// Optional annotations that help clients decide how to display or route this content.
  final Annotations? annotations;

  /// Base64-encoded media payload.
  final String data;

  /// MIME type describing the encoded media payload.
  final String mimeType;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (annotations != null) 'annotations': annotations!.toJson(),
    'data': data,
    'mimeType': mimeType,
    if (meta != null) '_meta': meta!,
  };

  AudioContent copyWith({
    Object? annotations = acpUnset,
    String? data,
    String? mimeType,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AudioContent(
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    data: data ?? this.data,
    mimeType: mimeType ?? this.mimeType,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AudioContent &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.data, data) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(data),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AudioContent(annotations: $annotations, data: $data, mimeType: $mimeType, meta: $meta)';
}

/// An account or credential the Agent has configured, such as a signed-in user
/// account or an API key.
///
/// All fields are for display only. Agents MUST NOT put secrets in any field.
/// Clients MUST NOT use the fields as stable account identifiers.
/// Clients SHOULD NOT log `name`, `email`, or `organization`, or send them
/// elsewhere, such as to telemetry.
///
/// See protocol docs: [Accounts](https://agentclientprotocol.com/protocol/v1/draft/authentication#accounts)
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

  /// Human-readable name for the account, for example `Claude Max`,
  /// `OpenAI API key`, or `Vertex AI`. Clients can show it on its own.
  final String label;

  /// Short description shown with the label, such as the credential source
  /// `API key helper`. Agents MUST NOT put credentials in this field.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Authentication capabilities supported by the client.
///
/// Advertised during initialization to inform the agent which authentication
/// method types the client can handle. This governs opt-in types that require
/// additional client-side support.
final class AuthCapabilities {
  const AuthCapabilities({
    this.terminal = false,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthCapabilities(
    terminal: AcpJson.readWithDefault<bool>(
      map,
      'terminal',
      AcpJson.expectBool,
      () => false,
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

  static const Set<String> _knownKeys = <String>{'terminal', '_meta'};

  /// Whether the client supports `terminal` authentication methods.
  ///
  /// The client SHOULD set this to `true` only when it can reproduce the
  /// configured agent invocation in an interactive terminal. When `true`, the
  /// agent MAY include `terminal` entries in its authentication methods.
  final bool terminal;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'terminal': terminal,
    if (meta != null) '_meta': meta!,
  };

  AuthCapabilities copyWith({
    bool? terminal,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthCapabilities(
    terminal: terminal ?? this.terminal,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthCapabilities &&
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
  String toString() => 'AuthCapabilities(terminal: $terminal, meta: $meta)';
}

/// Describes an available authentication method.
///
/// The `type` field acts as the discriminator in the serialized JSON form.
/// When no `type` is present, the method is treated as `agent`.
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
      default:
        if (tag == null) {
          try {
            return AuthMethodAgentVariant.fromJson(map, path);
          } on AcpFormatException {
            // Try next fallback variant.
          }
        }
        return AuthMethodUnknown.fromJson(map, path);
    }
  }
}

/// Client runs the configured agent program as a separate interactive
/// process, without passing this method to `authenticate`.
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

/// Agent handles authentication itself through `authenticate`.
///
/// This is the default when no `type` is specified.
final class AuthMethodAgentVariant extends AuthMethod {
  const AuthMethodAgentVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory AuthMethodAgentVariant.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return AuthMethodAgentVariant(AuthMethodAgent._fromMap(map, path));
  }

  final AuthMethodAgent value;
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

/// Agent handles authentication itself through `authenticate`.
///
/// This is the default authentication method type.
final class AuthMethodAgent {
  const AuthMethodAgent({
    required this.id,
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
    id: AcpJson.readRequired<AuthMethodId>(
      map,
      'id',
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
    'id',
    'name',
    'description',
    '_meta',
  };

  /// Unique identifier for this authentication method.
  final AuthMethodId id;

  /// Human-readable name of the authentication method.
  final String name;

  /// Optional human-readable description of this authentication method.
  final String? description;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id,
    'name': name,
    if (description != null) 'description': description!,
    if (meta != null) '_meta': meta!,
  };

  AuthMethodAgent copyWith({
    AuthMethodId? id,
    String? name,
    Object? description = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthMethodAgent(
    id: id ?? this.id,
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
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AuthMethodAgent(id: $id, name: $name, description: $description, meta: $meta)';
}

/// Typed identifier used for auth method values on the wire.
typedef AuthMethodId = String;

/// Terminal-based authentication method.
///
/// The client runs the configured agent program as a separate interactive
/// process for the user to authenticate via a TUI. Agents MUST advertise this
/// method only when the client enabled its terminal authentication capability.
/// A zero exit status signals success. Any other termination signals failure.
/// The client MUST NOT pass this method to `authenticate`.
final class AuthMethodTerminal {
  const AuthMethodTerminal({
    required this.id,
    required this.name,
    this.description,
    this.args = const <String>[],
    this.env = const <String, String>{},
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
    id: AcpJson.readRequired<AuthMethodId>(
      map,
      'id',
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
    env: AcpJson.readWithDefault<Map<String, String>>(
      map,
      'env',
      (v, p) => AcpJson.expectMapOf<String>(v, AcpJson.expectString, path: p),
      () => const <String, String>{},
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
    'id',
    'name',
    'description',
    'args',
    'env',
    '_meta',
  };

  /// Unique identifier for this authentication method.
  final AuthMethodId id;

  /// Human-readable name of the authentication method.
  final String name;

  /// Optional human-readable description of this authentication method.
  final String? description;

  /// Additional arguments to append to the configured agent invocation for terminal auth.
  final List<String> args;

  /// Additional environment variables to set on the configured agent invocation for terminal auth.
  /// These values override same-named variables in the base launch configuration.
  final Map<String, String> env;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id,
    'name': name,
    if (description != null) 'description': description!,
    'args': args,
    'env': env,
    if (meta != null) '_meta': meta!,
  };

  AuthMethodTerminal copyWith({
    AuthMethodId? id,
    String? name,
    Object? description = acpUnset,
    List<String>? args,
    Map<String, String>? env,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthMethodTerminal(
    id: id ?? this.id,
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
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.args, args) &&
          AcpJson.deepEquals(other.env, env) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(args),
    AcpJson.deepHash(env),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'AuthMethodTerminal(id: $id, name: $name, description: $description, args: $args, env: $env, meta: $meta)';
}

/// The Agent's authentication state.
///
/// It says whether the user needs to sign in before the Agent can start a session.
///
/// See protocol docs: [States](https://agentclientprotocol.com/protocol/v1/draft/authentication#states)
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
/// See protocol docs: [Authentication status](https://agentclientprotocol.com/protocol/v1/draft/authentication#authentication-status)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// See protocol docs: [Querying the status](https://agentclientprotocol.com/protocol/v1/draft/authentication#querying-the-status)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// See protocol docs: [Querying the status](https://agentclientprotocol.com/protocol/v1/draft/authentication#querying-the-status)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// See protocol docs: [Status updates](https://agentclientprotocol.com/protocol/v1/draft/authentication#status-updates)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Request parameters for the authenticate method.
///
/// Specifies which authentication method to use.
final class AuthenticateRequest {
  const AuthenticateRequest({
    required this.methodId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthenticateRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthenticateRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthenticateRequest(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'methodId': methodId,
    if (meta != null) '_meta': meta!,
  };

  AuthenticateRequest copyWith({
    AuthMethodId? methodId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthenticateRequest(
    methodId: methodId ?? this.methodId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthenticateRequest &&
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
  String toString() => 'AuthenticateRequest(methodId: $methodId, meta: $meta)';
}

/// Response to the `authenticate` method.
final class AuthenticateResponse {
  const AuthenticateResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AuthenticateResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AuthenticateResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AuthenticateResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  AuthenticateResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AuthenticateResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuthenticateResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'AuthenticateResponse(meta: $meta)';
}

/// Information about a command.
final class AvailableCommand {
  const AvailableCommand({
    required this.name,
    required this.description,
    this.input,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory AvailableCommand.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static AvailableCommand _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => AvailableCommand(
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

  /// Command name (e.g., `create_plan`, `research_codebase`).
  final String name;

  /// Human-readable description of what the command does.
  final String description;

  /// Input for the command if required
  final AvailableCommandInput? input;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  AvailableCommand copyWith({
    String? name,
    String? description,
    Object? input = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => AvailableCommand(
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
      (other is AvailableCommand &&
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
      'AvailableCommand(name: $name, description: $description, input: $input, meta: $meta)';
}

/// The input specification for a command.
sealed class AvailableCommandInput {
  const AvailableCommandInput();

  Map<String, Object?> toJson();

  factory AvailableCommandInput.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    if (map.containsKey('hint')) {
      try {
        return AvailableCommandInputUnstructured.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    return AvailableCommandInputUnknown.fromJson(map, path);
  }
}

/// All text that was typed after the command name is provided as input.
final class AvailableCommandInputUnstructured extends AvailableCommandInput {
  const AvailableCommandInputUnstructured(this.value);

  factory AvailableCommandInputUnstructured.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return AvailableCommandInputUnstructured(
      UnstructuredCommandInput._fromMap(map, path),
    );
  }

  final UnstructuredCommandInput value;

  @override
  Map<String, Object?> toJson() => <String, Object?>{...value.toJson()};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvailableCommandInputUnstructured &&
          AcpJson.deepEquals(other.value, value));

  @override
  int get hashCode => Object.hashAll(<Object?>[AcpJson.deepHash(value)]);

  @override
  String toString() => 'AvailableCommandInputUnstructured(value: $value)';
}

/// Forward-compatible fallback for unrecognized [AvailableCommandInput] values.
final class AvailableCommandInputUnknown extends AvailableCommandInput {
  const AvailableCommandInputUnknown({required this.rawJson});

  factory AvailableCommandInputUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return AvailableCommandInputUnknown(
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AvailableCommandInputUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'AvailableCommandInputUnknown($rawJson)';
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

  /// Commands the agent can execute
  final List<AvailableCommand> availableCommands;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Binary resource contents.
final class BlobResourceContents {
  const BlobResourceContents({
    required this.blob,
    this.mimeType,
    required this.uri,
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
    mimeType: AcpJson.readOptional<String>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    uri: AcpJson.readRequired<String>(
      map,
      'uri',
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
    'blob',
    'mimeType',
    'uri',
    '_meta',
  };

  /// Base64-encoded bytes for a binary resource payload.
  final String blob;

  /// MIME type describing the encoded media payload.
  final String? mimeType;

  /// URI associated with this resource or media payload.
  final String uri;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'blob': blob,
    if (mimeType != null) 'mimeType': mimeType!,
    'uri': uri,
    if (meta != null) '_meta': meta!,
  };

  BlobResourceContents copyWith({
    String? blob,
    Object? mimeType = acpUnset,
    String? uri,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => BlobResourceContents(
    blob: blob ?? this.blob,
    mimeType: identical(mimeType, acpUnset)
        ? this.mimeType
        : mimeType as String?,
    uri: uri ?? this.uri,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlobResourceContents &&
          AcpJson.deepEquals(other.blob, blob) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.uri, uri) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(blob),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(uri),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'BlobResourceContents(blob: $blob, mimeType: $mimeType, uri: $uri, meta: $meta)';
}

/// Capabilities for boolean session configuration options.
///
/// Supplying `{}` means the client supports boolean session configuration options.
final class BooleanConfigOptionCapabilities {
  const BooleanConfigOptionCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory BooleanConfigOptionCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static BooleanConfigOptionCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => BooleanConfigOptionCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  BooleanConfigOptionCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => BooleanConfigOptionCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BooleanConfigOptionCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'BooleanConfigOptionCapabilities(meta: $meta)';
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

  /// Optional title for the property.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Human-readable description.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// Default value.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no default value is provided.
  final bool? defaultField;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Notification to cancel ongoing operations for a session.
///
/// See protocol docs: [Cancellation](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#cancellation)
final class CancelNotification {
  const CancelNotification({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CancelNotification.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CancelNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CancelNotification(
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

  /// The ID of the session to cancel operations for.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  CancelNotification copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CancelNotification(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CancelNotification &&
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
  String toString() => 'CancelNotification(sessionId: $sessionId, meta: $meta)';
}

/// Notification to cancel an ongoing request.
///
/// See protocol docs: [Request Cancellation](https://agentclientprotocol.com/protocol/v1/draft/cancellation)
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

  /// The ID of the request to cancel.
  final RequestId requestId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Capabilities supported by the client.
///
/// Advertised during initialization to inform the agent about
/// available features and methods.
///
/// See protocol docs: [Client Capabilities](https://agentclientprotocol.com/protocol/v1/draft/initialization#client-capabilities)
final class ClientCapabilities {
  const ClientCapabilities({
    this.fs = const FileSystemCapabilities(),
    this.terminal = false,
    this.session,
    this.subagents,
    this.plan,
    this.auth = const AuthCapabilities(),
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
    fs: AcpJson.readWithDefault<FileSystemCapabilities>(
      map,
      'fs',
      FileSystemCapabilities.fromJson,
      () => const FileSystemCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    terminal: AcpJson.readWithDefault<bool>(
      map,
      'terminal',
      AcpJson.expectBool,
      () => false,
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    session: AcpJson.readOptional<ClientSessionCapabilities>(
      map,
      'session',
      ClientSessionCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    subagents: AcpJson.readOptional<SubagentCapabilities>(
      map,
      'subagents',
      SubagentCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    plan: AcpJson.readOptional<PlanCapabilities>(
      map,
      'plan',
      PlanCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    auth: AcpJson.readWithDefault<AuthCapabilities>(
      map,
      'auth',
      AuthCapabilities.fromJson,
      () => const AuthCapabilities(),
      parentPath: path,
      defaultOnNull: true,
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
    'fs',
    'terminal',
    'session',
    'subagents',
    'plan',
    'auth',
    'elicitation',
    '_meta',
  };

  /// File system capabilities supported by the client.
  /// Determines which file operations the agent can request.
  final FileSystemCapabilities fs;

  /// Whether the Client support all `terminal/*` methods.
  final bool terminal;

  /// Session-related capabilities supported by the client.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise any
  /// session-related extensions.
  final ClientSessionCapabilities? session;

  /// Whether the client understands exposed subagent sessions.
  ///
  /// Optional and nullable. Omitted or `null` both mean the client does not
  /// advertise support.
  /// Supplying `{}` means the client understands child associations, work-state
  /// snapshots, session-directed messages, and restricted-session semantics.
  ///
  /// See protocol docs: [Subagents](https://agentclientprotocol.com/protocol/v1/draft/subagents)
  final SubagentCapabilities? subagents;

  /// Whether the Client supports `plan_update` and `plan_removed` session updates.
  ///
  /// Optional. Omitted or `null` both mean the Client does not advertise support.
  /// Supplying `{}` means the Client can receive both update types.
  final PlanCapabilities? plan;

  /// Authentication capabilities supported by the client.
  /// Determines which authentication method types the agent may include
  /// in its `InitializeResponse`.
  final AuthCapabilities auth;

  /// Elicitation capabilities supported by the client.
  /// Determines which elicitation modes the agent may use.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise
  /// elicitation support.
  final ElicitationCapabilities? elicitation;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'fs': fs.toJson(),
    'terminal': terminal,
    if (session != null) 'session': session!.toJson(),
    if (subagents != null) 'subagents': subagents!.toJson(),
    if (plan != null) 'plan': plan!.toJson(),
    'auth': auth.toJson(),
    if (elicitation != null) 'elicitation': elicitation!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ClientCapabilities copyWith({
    FileSystemCapabilities? fs,
    bool? terminal,
    Object? session = acpUnset,
    Object? subagents = acpUnset,
    Object? plan = acpUnset,
    AuthCapabilities? auth,
    Object? elicitation = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ClientCapabilities(
    fs: fs ?? this.fs,
    terminal: terminal ?? this.terminal,
    session: identical(session, acpUnset)
        ? this.session
        : session as ClientSessionCapabilities?,
    subagents: identical(subagents, acpUnset)
        ? this.subagents
        : subagents as SubagentCapabilities?,
    plan: identical(plan, acpUnset) ? this.plan : plan as PlanCapabilities?,
    auth: auth ?? this.auth,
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
          AcpJson.deepEquals(other.fs, fs) &&
          AcpJson.deepEquals(other.terminal, terminal) &&
          AcpJson.deepEquals(other.session, session) &&
          AcpJson.deepEquals(other.subagents, subagents) &&
          AcpJson.deepEquals(other.plan, plan) &&
          AcpJson.deepEquals(other.auth, auth) &&
          AcpJson.deepEquals(other.elicitation, elicitation) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(fs),
    AcpJson.deepHash(terminal),
    AcpJson.deepHash(session),
    AcpJson.deepHash(subagents),
    AcpJson.deepHash(plan),
    AcpJson.deepHash(auth),
    AcpJson.deepHash(elicitation),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ClientCapabilities(fs: $fs, terminal: $terminal, session: $session, subagents: $subagents, plan: $plan, auth: $auth, elicitation: $elicitation, meta: $meta)';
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
    required this.id,
    required this.error,
    this.extra = const <String, Object?>{},
  });

  factory ClientResponseError.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ClientResponseError(
      id: AcpJson.readRequired<RequestId>(
        map,
        'id',
        RequestId.fromJson,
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
  final RequestId id;

  /// Method-specific error data.
  final Error error;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id.toJson(),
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

/// Session-related capabilities supported by the client.
final class ClientSessionCapabilities {
  const ClientSessionCapabilities({
    this.compaction,
    this.configOptions,
    this.notices,
    this.promptSuggestions,
    this.cursors,
    this.tokenUsage,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ClientSessionCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ClientSessionCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ClientSessionCapabilities(
    compaction: AcpJson.readOptional<CompactionCapabilities>(
      map,
      'compaction',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    configOptions: AcpJson.readOptional<SessionConfigOptionsCapabilities>(
      map,
      'configOptions',
      SessionConfigOptionsCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    notices: AcpJson.readOptional<NoticeCapabilities>(
      map,
      'notices',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    promptSuggestions: AcpJson.readOptional<PromptSuggestionsCapabilities>(
      map,
      'promptSuggestions',
      PromptSuggestionsCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    cursors: AcpJson.readOptional<SessionCursorsCapabilities>(
      map,
      'cursors',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    tokenUsage: AcpJson.readOptional<TokenUsageCapabilities>(
      map,
      'tokenUsage',
      AcpJson.expectMap,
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
    'compaction',
    'configOptions',
    'notices',
    'promptSuggestions',
    'cursors',
    'tokenUsage',
    '_meta',
  };

  /// Support for ID-addressed context compaction updates. Omitted or `null`
  /// means unsupported. `{}` advertises the complete compaction contract.
  final CompactionCapabilities? compaction;

  /// Config option capabilities supported by the client.
  ///
  /// Omitted or `null` both mean the client does not advertise support for any
  /// config option extensions.
  final SessionConfigOptionsCapabilities? configOptions;

  /// Support for live user-facing `notice` session updates.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise support.
  /// Supplying `{}` means the client can present notices to the user.
  final NoticeCapabilities? notices;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Support for `prompt_suggestions_update` session updates.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise support.
  /// Supplying `{}` means the client can offer prompt suggestions made of
  /// `text` and `resource_link` content blocks.
  final PromptSuggestionsCapabilities? promptSuggestions;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Support for `cursor_update` session updates.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise support.
  /// Supplying `{}` means the client handles `cursor_update`.
  final SessionCursorsCapabilities? cursors;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Support for `token_usage` session updates.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Client does not advertise support.
  /// Supplying `{}` means the Client handles `token_usage`.
  final TokenUsageCapabilities? tokenUsage;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (compaction != null) 'compaction': compaction!,
    if (configOptions != null) 'configOptions': configOptions!.toJson(),
    if (notices != null) 'notices': notices!,
    if (promptSuggestions != null)
      'promptSuggestions': promptSuggestions!.toJson(),
    if (cursors != null) 'cursors': cursors!,
    if (tokenUsage != null) 'tokenUsage': tokenUsage!,
    if (meta != null) '_meta': meta!,
  };

  ClientSessionCapabilities copyWith({
    Object? compaction = acpUnset,
    Object? configOptions = acpUnset,
    Object? notices = acpUnset,
    Object? promptSuggestions = acpUnset,
    Object? cursors = acpUnset,
    Object? tokenUsage = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ClientSessionCapabilities(
    compaction: identical(compaction, acpUnset)
        ? this.compaction
        : compaction as CompactionCapabilities?,
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as SessionConfigOptionsCapabilities?,
    notices: identical(notices, acpUnset)
        ? this.notices
        : notices as NoticeCapabilities?,
    promptSuggestions: identical(promptSuggestions, acpUnset)
        ? this.promptSuggestions
        : promptSuggestions as PromptSuggestionsCapabilities?,
    cursors: identical(cursors, acpUnset)
        ? this.cursors
        : cursors as SessionCursorsCapabilities?,
    tokenUsage: identical(tokenUsage, acpUnset)
        ? this.tokenUsage
        : tokenUsage as TokenUsageCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientSessionCapabilities &&
          AcpJson.deepEquals(other.compaction, compaction) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.notices, notices) &&
          AcpJson.deepEquals(other.promptSuggestions, promptSuggestions) &&
          AcpJson.deepEquals(other.cursors, cursors) &&
          AcpJson.deepEquals(other.tokenUsage, tokenUsage) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(compaction),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(notices),
    AcpJson.deepHash(promptSuggestions),
    AcpJson.deepHash(cursors),
    AcpJson.deepHash(tokenUsage),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ClientSessionCapabilities(compaction: $compaction, configOptions: $configOptions, notices: $notices, promptSuggestions: $promptSuggestions, cursors: $cursors, tokenUsage: $tokenUsage, meta: $meta)';
}

/// Request parameters for closing an active session.
///
/// If supported, the agent **must** cancel any ongoing work related to the session
/// (treat it as if `session/cancel` was called) and then free up any resources
/// associated with the session.
///
/// Only available if the Agent supports the `sessionCapabilities.close` capability.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Client support for ID-addressed context compaction updates.
typedef CompactionCapabilities = Map<String, Object?>;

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
/// Agents MUST only send this update when the Client advertised
/// the `session.compaction` Client capability.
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

  /// Metadata scoped to this chunk. Omission and `null` both mean absent.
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
/// Agents MUST only send this update when the Client advertised
/// the `session.compaction` Client capability.
///
/// `summary`, `error`, and `_meta` have patch semantics: omission leaves the
/// stored value unchanged, `null` clears it, and a concrete value replaces it.
/// `summary: []` also clears the summary.
final class CompactionUpdate {
  const CompactionUpdate({
    required this.compactionId,
    required this.status,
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
    status: AcpJson.readRequired<CompactionStatus>(
      map,
      'status',
      CompactionStatus.fromJson,
      parentPath: path,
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
  final CompactionStatus status;

  /// Complete replacement user-displayable summary content for the compaction.
  final List<ContentBlock>? summary;

  /// Human-readable error details for the compaction.
  final String? error;

  /// Extensible metadata patch for this compaction.
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'compactionId': compactionId,
    'status': status.toJson(),
    if (summary != null)
      'summary': summary!.map<Object?>((item) => item.toJson()).toList(),
    if (error != null) 'error': error!,
    if (meta != null) '_meta': meta!,
  };

  CompactionUpdate copyWith({
    CompactionId? compactionId,
    CompactionStatus? status,
    Object? summary = acpUnset,
    Object? error = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CompactionUpdate(
    compactionId: compactionId ?? this.compactionId,
    status: status ?? this.status,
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

/// Notification sent by the agent when a URL-based elicitation is complete.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// - Language model output streamed through `session/update` notifications
/// - Progress updates and results from tool calls
///
/// This structure is compatible with the Model Context Protocol (MCP), so agents can
/// forward content from MCP tool outputs without transformation.
///
/// See protocol docs: [Content](https://agentclientprotocol.com/protocol/v1/draft/content)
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
/// All agents MUST support text content blocks in prompts.
/// Clients SHOULD render this text as Markdown.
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

/// References to resources that the agent can access.
///
/// All agents MUST support resource links in prompts.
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

/// A streamed item of content
final class ContentChunk {
  const ContentChunk({
    required this.content,
    this.messageId,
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
    content: AcpJson.readRequired<ContentBlock>(
      map,
      'content',
      ContentBlock.fromJson,
      parentPath: path,
    ),
    messageId: AcpJson.readOptional<MessageId>(
      map,
      'messageId',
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
    'content',
    'messageId',
    '_meta',
  };

  /// A single item of content
  final ContentBlock content;

  /// A unique identifier for the message this chunk belongs to.
  ///
  /// All chunks belonging to the same message share the same `messageId`.
  /// A change in `messageId` indicates a new message has started.
  final MessageId? messageId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'content': content.toJson(),
    if (messageId != null) 'messageId': messageId!,
    if (meta != null) '_meta': meta!,
  };

  ContentChunk copyWith({
    ContentBlock? content,
    Object? messageId = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ContentChunk(
    content: content ?? this.content,
    messageId: identical(messageId, acpUnset)
        ? this.messageId
        : messageId as MessageId?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentChunk &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(content),
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ContentChunk(content: $content, messageId: $messageId, meta: $meta)';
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Request from the agent to elicit structured user input.
///
/// The agent sends this to the client to request information from the user,
/// either via a form or by directing them to a URL.
/// Elicitations are tied to a session (optionally a tool call) or a request.
sealed class CreateElicitationRequest {
  const CreateElicitationRequest();

  /// A human-readable message describing what input is needed.
  String get message;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Form-based elicitation where the client renders a form from the provided schema.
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

/// URL-based elicitation where the client directs the user to a URL.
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

/// Response from the client to an elicitation request.
sealed class CreateElicitationResponse {
  const CreateElicitationResponse();

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Request to create a new terminal and execute a command.
final class CreateTerminalRequest {
  const CreateTerminalRequest({
    required this.sessionId,
    required this.command,
    this.args = const <String>[],
    this.env = const <EnvVariable>[],
    this.cwd,
    this.outputByteLimit,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CreateTerminalRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CreateTerminalRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CreateTerminalRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    command: AcpJson.readRequired<String>(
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
    cwd: AcpJson.readOptional<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    outputByteLimit: AcpJson.readOptional<int>(
      map,
      'outputByteLimit',
      AcpJson.expectInt,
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
    'command',
    'args',
    'env',
    'cwd',
    'outputByteLimit',
    '_meta',
  };

  /// The session ID for this request.
  final SessionId sessionId;

  /// The command to execute.
  final String command;

  /// Array of command arguments.
  final List<String> args;

  /// Environment variables for the command.
  final List<EnvVariable> env;

  /// Working directory for the command. Must be an absolute path.
  final String? cwd;

  /// Maximum number of output bytes to retain.
  ///
  /// When the limit is exceeded, the Client truncates from the beginning of the output
  /// to stay within the limit.
  ///
  /// The Client MUST ensure truncation happens at a character boundary to maintain valid
  /// string output, even if this means the retained output is slightly less than the
  /// specified limit.
  final int? outputByteLimit;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'command': command,
    'args': args,
    'env': env.map<Object?>((item) => item.toJson()).toList(),
    if (cwd != null) 'cwd': cwd!,
    if (outputByteLimit != null) 'outputByteLimit': outputByteLimit!,
    if (meta != null) '_meta': meta!,
  };

  CreateTerminalRequest copyWith({
    SessionId? sessionId,
    String? command,
    List<String>? args,
    List<EnvVariable>? env,
    Object? cwd = acpUnset,
    Object? outputByteLimit = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CreateTerminalRequest(
    sessionId: sessionId ?? this.sessionId,
    command: command ?? this.command,
    args: args ?? this.args,
    env: env ?? this.env,
    cwd: identical(cwd, acpUnset) ? this.cwd : cwd as String?,
    outputByteLimit: identical(outputByteLimit, acpUnset)
        ? this.outputByteLimit
        : outputByteLimit as int?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateTerminalRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.command, command) &&
          AcpJson.deepEquals(other.args, args) &&
          AcpJson.deepEquals(other.env, env) &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(other.outputByteLimit, outputByteLimit) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(command),
    AcpJson.deepHash(args),
    AcpJson.deepHash(env),
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(outputByteLimit),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CreateTerminalRequest(sessionId: $sessionId, command: $command, args: $args, env: $env, cwd: $cwd, outputByteLimit: $outputByteLimit, meta: $meta)';
}

/// Response containing the ID of the created terminal.
final class CreateTerminalResponse {
  const CreateTerminalResponse({
    required this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CreateTerminalResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CreateTerminalResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CreateTerminalResponse(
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

  /// The unique identifier for the created terminal.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'terminalId': terminalId,
    if (meta != null) '_meta': meta!,
  };

  CreateTerminalResponse copyWith({
    TerminalId? terminalId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CreateTerminalResponse(
    terminalId: terminalId ?? this.terminalId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreateTerminalResponse &&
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
      'CreateTerminalResponse(terminalId: $terminalId, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// The running total of tokens for a session and its subagents.
///
/// It has the same token count fields as `Usage`. The optional `models` list splits
/// the total by model.
///
/// The total covers the model calls that the Agent knows of for the session and its
/// subagents, counted from a point the Agent chooses. Agents MUST NOT include sessions
/// other than this session and its subagents. A value lower than the previous one
/// means the Agent reset its total.
///
/// Each value replaces the previous one as a whole. Clients MUST NOT add up successive
/// values, add `token_usage` values to them, or add a child session's value to an
/// ancestor's, which already includes it.
///
/// See the [Token Usage RFD](https://agentclientprotocol.com/rfds/token-usage).
final class CumulativeUsage {
  const CumulativeUsage({
    required this.totalTokens,
    this.inputTokens,
    this.outputTokens,
    this.thoughtTokens,
    this.cachedReadTokens,
    this.cachedWriteTokens,
    this.meta,
    this.models,
    this.extra = const <String, Object?>{},
  });

  factory CumulativeUsage.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CumulativeUsage _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CumulativeUsage(
    totalTokens: AcpJson.readRequired<int>(
      map,
      'totalTokens',
      AcpJson.expectInt,
      parentPath: path,
    ),
    inputTokens: AcpJson.readOptional<int>(
      map,
      'inputTokens',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    outputTokens: AcpJson.readOptional<int>(
      map,
      'outputTokens',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    thoughtTokens: AcpJson.readOptional<int>(
      map,
      'thoughtTokens',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    cachedReadTokens: AcpJson.readOptional<int>(
      map,
      'cachedReadTokens',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    cachedWriteTokens: AcpJson.readOptional<int>(
      map,
      'cachedWriteTokens',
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
    models: AcpJson.readOptional<List<ModelUsage>>(
      map,
      'models',
      (v, p) => AcpJson.expectList<ModelUsage>(v, ModelUsage.fromJson, path: p),
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{
    'totalTokens',
    'inputTokens',
    'outputTokens',
    'thoughtTokens',
    'cachedReadTokens',
    'cachedWriteTokens',
    '_meta',
    'models',
  };

  /// All tokens processed: input plus output.
  ///
  /// Required and non-null. An Agent that sends both `inputTokens` and `outputTokens`
  /// MUST send a `totalTokens` equal to their sum.
  final int totalTokens;

  /// All input tokens, including cached input. Part of `totalTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  /// Agents SHOULD send it when they know it.
  final int? inputTokens;

  /// All generated tokens, including reasoning. Part of `totalTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  /// Agents SHOULD send it when they know it.
  final int? outputTokens;

  /// Output tokens spent on thoughts or reasoning. Part of `outputTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  final int? thoughtTokens;

  /// Input tokens read from the prompt cache. Part of `inputTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  final int? cachedReadTokens;

  /// Input tokens written to the prompt cache. Part of `inputTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  final int? cachedWriteTokens;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// The total, split by model.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting the
  /// split. Each model has one entry, and Agents MUST NOT count the same tokens in more
  /// than one entry. The entries add up to the total, or to less when the Agent does not
  /// know which model used some of the tokens.
  final List<ModelUsage>? models;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'totalTokens': totalTokens,
    if (inputTokens != null) 'inputTokens': inputTokens!,
    if (outputTokens != null) 'outputTokens': outputTokens!,
    if (thoughtTokens != null) 'thoughtTokens': thoughtTokens!,
    if (cachedReadTokens != null) 'cachedReadTokens': cachedReadTokens!,
    if (cachedWriteTokens != null) 'cachedWriteTokens': cachedWriteTokens!,
    if (meta != null) '_meta': meta!,
    if (models != null)
      'models': models!.map<Object?>((item) => item.toJson()).toList(),
  };

  CumulativeUsage copyWith({
    int? totalTokens,
    Object? inputTokens = acpUnset,
    Object? outputTokens = acpUnset,
    Object? thoughtTokens = acpUnset,
    Object? cachedReadTokens = acpUnset,
    Object? cachedWriteTokens = acpUnset,
    Object? meta = acpUnset,
    Object? models = acpUnset,
    Map<String, Object?>? extra,
  }) => CumulativeUsage(
    totalTokens: totalTokens ?? this.totalTokens,
    inputTokens: identical(inputTokens, acpUnset)
        ? this.inputTokens
        : inputTokens as int?,
    outputTokens: identical(outputTokens, acpUnset)
        ? this.outputTokens
        : outputTokens as int?,
    thoughtTokens: identical(thoughtTokens, acpUnset)
        ? this.thoughtTokens
        : thoughtTokens as int?,
    cachedReadTokens: identical(cachedReadTokens, acpUnset)
        ? this.cachedReadTokens
        : cachedReadTokens as int?,
    cachedWriteTokens: identical(cachedWriteTokens, acpUnset)
        ? this.cachedWriteTokens
        : cachedWriteTokens as int?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    models: identical(models, acpUnset)
        ? this.models
        : models as List<ModelUsage>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CumulativeUsage &&
          AcpJson.deepEquals(other.totalTokens, totalTokens) &&
          AcpJson.deepEquals(other.inputTokens, inputTokens) &&
          AcpJson.deepEquals(other.outputTokens, outputTokens) &&
          AcpJson.deepEquals(other.thoughtTokens, thoughtTokens) &&
          AcpJson.deepEquals(other.cachedReadTokens, cachedReadTokens) &&
          AcpJson.deepEquals(other.cachedWriteTokens, cachedWriteTokens) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.models, models) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(totalTokens),
    AcpJson.deepHash(inputTokens),
    AcpJson.deepHash(outputTokens),
    AcpJson.deepHash(thoughtTokens),
    AcpJson.deepHash(cachedReadTokens),
    AcpJson.deepHash(cachedWriteTokens),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(models),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CumulativeUsage(totalTokens: $totalTokens, inputTokens: $inputTokens, outputTokens: $outputTokens, thoughtTokens: $thoughtTokens, cachedReadTokens: $cachedReadTokens, cachedWriteTokens: $cachedWriteTokens, meta: $meta, models: $models)';
}

/// The current mode of the session has changed
///
/// See protocol docs: [Session Modes](https://agentclientprotocol.com/protocol/v1/draft/session-modes)
final class CurrentModeUpdate {
  const CurrentModeUpdate({
    required this.currentModeId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CurrentModeUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CurrentModeUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CurrentModeUpdate(
    currentModeId: AcpJson.readRequired<SessionModeId>(
      map,
      'currentModeId',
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

  static const Set<String> _knownKeys = <String>{'currentModeId', '_meta'};

  /// The ID of the current mode
  final SessionModeId currentModeId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'currentModeId': currentModeId,
    if (meta != null) '_meta': meta!,
  };

  CurrentModeUpdate copyWith({
    SessionModeId? currentModeId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CurrentModeUpdate(
    currentModeId: currentModeId ?? this.currentModeId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CurrentModeUpdate &&
          AcpJson.deepEquals(other.currentModeId, currentModeId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(currentModeId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CurrentModeUpdate(currentModeId: $currentModeId, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Where a session cursor is, relative to an entity the Client holds.
///
/// The anchor names the entity by its type and ID, and `position` says on which
/// side of that entity the cursor is. A known `type` with a malformed payload is
/// an error. It does not fall back to the unknown-type variant.
///
/// See the [Session Cursors RFD](https://agentclientprotocol.com/rfds/session-cursors).
sealed class CursorAnchor {
  const CursorAnchor();

  /// Discriminator wire value (`type`), if present.
  String? get discriminator;

  Map<String, Object?> toJson();

  factory CursorAnchor.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    final tag = rawTag is String ? rawTag : null;
    switch (tag) {
      case 'user_message':
        return CursorAnchorUserMessage.fromJson(map, path);
      case 'agent_message':
        return CursorAnchorAgentMessage.fromJson(map, path);
      case 'agent_thought':
        return CursorAnchorAgentThought.fromJson(map, path);
      case 'session_message':
        return CursorAnchorSessionMessage.fromJson(map, path);
      case 'tool_call':
        return CursorAnchorToolCall.fromJson(map, path);
      case 'compaction':
        return CursorAnchorCompaction.fromJson(map, path);
      default:
        return CursorAnchorUnknown.fromJson(map, path);
    }
  }
}

/// The cursor is next to a user message.
final class CursorAnchorUserMessage extends CursorAnchor {
  const CursorAnchorUserMessage(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory CursorAnchorUserMessage.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return CursorAnchorUserMessage(
      CursorMessageAnchor._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final CursorMessageAnchor value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'user_message';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'user_message',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorAnchorUserMessage &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'CursorAnchorUserMessage(value: $value, extra: $extra)';
}

/// The cursor is next to an agent message.
final class CursorAnchorAgentMessage extends CursorAnchor {
  const CursorAnchorAgentMessage(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory CursorAnchorAgentMessage.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return CursorAnchorAgentMessage(
      CursorMessageAnchor._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final CursorMessageAnchor value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'agent_message';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'agent_message',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorAnchorAgentMessage &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'CursorAnchorAgentMessage(value: $value, extra: $extra)';
}

/// The cursor is next to an agent thought.
final class CursorAnchorAgentThought extends CursorAnchor {
  const CursorAnchorAgentThought(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory CursorAnchorAgentThought.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return CursorAnchorAgentThought(
      CursorMessageAnchor._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final CursorMessageAnchor value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'agent_thought';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'agent_thought',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorAnchorAgentThought &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'CursorAnchorAgentThought(value: $value, extra: $extra)';
}

/// The cursor is next to a session-directed message.
final class CursorAnchorSessionMessage extends CursorAnchor {
  const CursorAnchorSessionMessage(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory CursorAnchorSessionMessage.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return CursorAnchorSessionMessage(
      CursorMessageAnchor._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final CursorMessageAnchor value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'session_message';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'session_message',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorAnchorSessionMessage &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'CursorAnchorSessionMessage(value: $value, extra: $extra)';
}

/// The cursor is next to a tool call.
final class CursorAnchorToolCall extends CursorAnchor {
  const CursorAnchorToolCall(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory CursorAnchorToolCall.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return CursorAnchorToolCall(
      CursorToolCallAnchor._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final CursorToolCallAnchor value;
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
      (other is CursorAnchorToolCall &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'CursorAnchorToolCall(value: $value, extra: $extra)';
}

/// The cursor is next to a compaction.
final class CursorAnchorCompaction extends CursorAnchor {
  const CursorAnchorCompaction(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory CursorAnchorCompaction.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return CursorAnchorCompaction(
      CursorCompactionAnchor._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final CursorCompactionAnchor value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'compaction';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'compaction',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorAnchorCompaction &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'CursorAnchorCompaction(value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [CursorAnchor] variants.
final class CursorAnchorUnknown extends CursorAnchor {
  const CursorAnchorUnknown({this.discriminator, required this.rawJson});

  factory CursorAnchorUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['type'];
    return CursorAnchorUnknown(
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
      (other is CursorAnchorUnknown &&
          other.discriminator == discriminator &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));

  @override
  String toString() =>
      'CursorAnchorUnknown(discriminator: $discriminator, rawJson: $rawJson)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// On which side of the anchored entity a session cursor is.
extension type const CursorAnchorPosition(String value) {
  factory CursorAnchorPosition.fromJson(Object? json, [String path = r'$']) =>
      CursorAnchorPosition(AcpJson.expectString(json, path));

  /// The cursor is immediately before the entity. The history before the
  /// cursor does not include the entity.
  static const CursorAnchorPosition before = CursorAnchorPosition('before');

  /// The cursor is immediately after the entity. The history before the
  /// cursor includes the entity and nothing that follows it in the timeline.
  static const CursorAnchorPosition after = CursorAnchorPosition('after');

  /// All specification-defined values for [CursorAnchorPosition].
  static const List<CursorAnchorPosition> values = <CursorAnchorPosition>[
    before,
    after,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// The methods that currently accept a session cursor.
///
/// See the [Session Cursors RFD](https://agentclientprotocol.com/rfds/session-cursors).
final class CursorCapabilities {
  const CursorCapabilities({
    this.fork,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CursorCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CursorCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CursorCapabilities(
    fork: AcpJson.readOptional<CursorForkCapabilities>(
      map,
      'fork',
      CursorForkCapabilities.fromJson,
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

  static const Set<String> _knownKeys = <String>{'fork', '_meta'};

  /// Permits the Client to fork the session at this cursor with `session/fork`.
  ///
  /// Omitted and `null` are equivalent and mean unsupported. An object (including `{}`)
  /// means supported.
  final CursorForkCapabilities? fork;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (fork != null) 'fork': fork!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  CursorCapabilities copyWith({
    Object? fork = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CursorCapabilities(
    fork: identical(fork, acpUnset)
        ? this.fork
        : fork as CursorForkCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorCapabilities &&
          AcpJson.deepEquals(other.fork, fork) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(fork),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'CursorCapabilities(fork: $fork, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// A session cursor anchor to a compaction.
final class CursorCompactionAnchor {
  const CursorCompactionAnchor({
    required this.compactionId,
    required this.position,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CursorCompactionAnchor.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CursorCompactionAnchor _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CursorCompactionAnchor(
    compactionId: AcpJson.readRequired<CompactionId>(
      map,
      'compactionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    position: AcpJson.readRequired<CursorAnchorPosition>(
      map,
      'position',
      CursorAnchorPosition.fromJson,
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
    'position',
    '_meta',
  };

  /// The ID of the anchored compaction.
  final CompactionId compactionId;

  /// On which side of the compaction the cursor is.
  final CursorAnchorPosition position;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'compactionId': compactionId,
    'position': position.toJson(),
    if (meta != null) '_meta': meta!,
  };

  CursorCompactionAnchor copyWith({
    CompactionId? compactionId,
    CursorAnchorPosition? position,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CursorCompactionAnchor(
    compactionId: compactionId ?? this.compactionId,
    position: position ?? this.position,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorCompactionAnchor &&
          AcpJson.deepEquals(other.compactionId, compactionId) &&
          AcpJson.deepEquals(other.position, position) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(compactionId),
    AcpJson.deepHash(position),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CursorCompactionAnchor(compactionId: $compactionId, position: $position, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Capability to fork the session at a cursor with `session/fork`.
///
/// Supplying `{}` advertises support. An omitted or `null` `fork` does not.
final class CursorForkCapabilities {
  const CursorForkCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CursorForkCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CursorForkCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CursorForkCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  CursorForkCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CursorForkCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorForkCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'CursorForkCapabilities(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Unique identifier for a session cursor within a session.
///
/// The Agent generates it, and it is never reused for another position in the
/// session. Clients MUST NOT parse, change, or construct it.
///
/// See the [Session Cursors RFD](https://agentclientprotocol.com/rfds/session-cursors).
typedef CursorId = String;

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// A session cursor anchor to a message. The anchor's `type` names the kind of message.
final class CursorMessageAnchor {
  const CursorMessageAnchor({
    required this.messageId,
    required this.position,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CursorMessageAnchor.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CursorMessageAnchor _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CursorMessageAnchor(
    messageId: AcpJson.readRequired<MessageId>(
      map,
      'messageId',
      AcpJson.expectString,
      parentPath: path,
    ),
    position: AcpJson.readRequired<CursorAnchorPosition>(
      map,
      'position',
      CursorAnchorPosition.fromJson,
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
    'position',
    '_meta',
  };

  /// The ID of the anchored message.
  final MessageId messageId;

  /// On which side of the message the cursor is.
  final CursorAnchorPosition position;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'messageId': messageId,
    'position': position.toJson(),
    if (meta != null) '_meta': meta!,
  };

  CursorMessageAnchor copyWith({
    MessageId? messageId,
    CursorAnchorPosition? position,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CursorMessageAnchor(
    messageId: messageId ?? this.messageId,
    position: position ?? this.position,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorMessageAnchor &&
          AcpJson.deepEquals(other.messageId, messageId) &&
          AcpJson.deepEquals(other.position, position) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(messageId),
    AcpJson.deepHash(position),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CursorMessageAnchor(messageId: $messageId, position: $position, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// A session cursor anchor to a tool call.
final class CursorToolCallAnchor {
  const CursorToolCallAnchor({
    required this.toolCallId,
    required this.position,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CursorToolCallAnchor.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CursorToolCallAnchor _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CursorToolCallAnchor(
    toolCallId: AcpJson.readRequired<ToolCallId>(
      map,
      'toolCallId',
      AcpJson.expectString,
      parentPath: path,
    ),
    position: AcpJson.readRequired<CursorAnchorPosition>(
      map,
      'position',
      CursorAnchorPosition.fromJson,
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
    'position',
    '_meta',
  };

  /// The ID of the anchored tool call.
  final ToolCallId toolCallId;

  /// On which side of the tool call the cursor is.
  final CursorAnchorPosition position;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'toolCallId': toolCallId,
    'position': position.toJson(),
    if (meta != null) '_meta': meta!,
  };

  CursorToolCallAnchor copyWith({
    ToolCallId? toolCallId,
    CursorAnchorPosition? position,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CursorToolCallAnchor(
    toolCallId: toolCallId ?? this.toolCallId,
    position: position ?? this.position,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorToolCallAnchor &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.position, position) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(position),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CursorToolCallAnchor(toolCallId: $toolCallId, position: $position, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// A session cursor upsert. A cursor names one position in the session's timeline.
///
/// The first update for a `cursorId` MUST include `anchor`. The anchor is fixed
/// after that, and later updates change only `capabilities`.
///
/// Agents MUST only send this update when the Client advertised
/// the `session.cursors` Client capability.
///
/// `capabilities` and `_meta` have patch semantics: omission leaves the stored
/// value unchanged, `null` clears it, and a concrete value replaces it.
///
/// See the [Session Cursors RFD](https://agentclientprotocol.com/rfds/session-cursors).
final class CursorUpdate {
  const CursorUpdate({
    required this.cursorId,
    this.capabilities,
    this.anchor,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory CursorUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static CursorUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => CursorUpdate(
    cursorId: AcpJson.readRequired<CursorId>(
      map,
      'cursorId',
      AcpJson.expectString,
      parentPath: path,
    ),
    capabilities: AcpJson.readOptional<CursorCapabilities>(
      map,
      'capabilities',
      CursorCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    anchor: AcpJson.readOptional<CursorAnchor>(
      map,
      'anchor',
      CursorAnchor.fromJson,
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
    'cursorId',
    'capabilities',
    'anchor',
    '_meta',
  };

  /// The Agent-owned ID of this cursor, unique within the session.
  final CursorId cursorId;

  /// The methods that currently accept this cursor.
  ///
  /// Omission leaves the capabilities unchanged, `null` clears them, and an object replaces
  /// the whole previous value. A new cursor starts with none.
  final CursorCapabilities? capabilities;

  /// Where the cursor is, relative to an entity the Client holds.
  ///
  /// Required on the first update for a cursor. The Agent MUST NOT change it afterwards.
  /// A later update can omit it or repeat the same anchor. Omitted and `null` are
  /// equivalent and leave the stored anchor unchanged.
  final CursorAnchor? anchor;

  /// Extensible metadata patch for this cursor.
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'cursorId': cursorId,
    if (capabilities != null) 'capabilities': capabilities!.toJson(),
    if (anchor != null) 'anchor': anchor!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  CursorUpdate copyWith({
    CursorId? cursorId,
    Object? capabilities = acpUnset,
    Object? anchor = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => CursorUpdate(
    cursorId: cursorId ?? this.cursorId,
    capabilities: identical(capabilities, acpUnset)
        ? this.capabilities
        : capabilities as CursorCapabilities?,
    anchor: identical(anchor, acpUnset) ? this.anchor : anchor as CursorAnchor?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CursorUpdate &&
          AcpJson.deepEquals(other.cursorId, cursorId) &&
          AcpJson.deepEquals(other.capabilities, capabilities) &&
          AcpJson.deepEquals(other.anchor, anchor) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cursorId),
    AcpJson.deepHash(capabilities),
    AcpJson.deepHash(anchor),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'CursorUpdate(cursorId: $cursorId, capabilities: $capabilities, anchor: $anchor, meta: $meta)';
}

/// Request parameters for deleting an existing session from `session/list`.
///
/// Only available if the Agent supports the `sessionCapabilities.delete` capability.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// A diff representing file modifications.
///
/// Shows changes to files in a format suitable for display in the client UI.
///
/// See protocol docs: [Content](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#content)
final class Diff {
  const Diff({
    required this.path,
    this.oldText,
    required this.newText,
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
    path: AcpJson.readRequired<String>(
      map,
      'path',
      AcpJson.expectString,
      parentPath: path,
    ),
    oldText: AcpJson.readOptional<String>(
      map,
      'oldText',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    newText: AcpJson.readRequired<String>(
      map,
      'newText',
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
    'path',
    'oldText',
    'newText',
    '_meta',
  };

  /// The absolute file path being modified.
  final String path;

  /// The original content (omitted or `null` for new files).
  final String? oldText;

  /// The new content after modification.
  final String newText;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'path': path,
    if (oldText != null) 'oldText': oldText!,
    'newText': newText,
    if (meta != null) '_meta': meta!,
  };

  Diff copyWith({
    String? path,
    Object? oldText = acpUnset,
    String? newText,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Diff(
    path: path ?? this.path,
    oldText: identical(oldText, acpUnset) ? this.oldText : oldText as String?,
    newText: newText ?? this.newText,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Diff &&
          AcpJson.deepEquals(other.path, path) &&
          AcpJson.deepEquals(other.oldText, oldText) &&
          AcpJson.deepEquals(other.newText, newText) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(path),
    AcpJson.deepHash(oldText),
    AcpJson.deepHash(newText),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'Diff(path: $path, oldText: $oldText, newText: $newText, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for `providers/disable`.
final class DisableProviderRequest {
  const DisableProviderRequest({
    required this.providerId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory DisableProviderRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static DisableProviderRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => DisableProviderRequest(
    providerId: AcpJson.readRequired<ProviderId>(
      map,
      'providerId',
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

  static const Set<String> _knownKeys = <String>{'providerId', '_meta'};

  /// Provider ID to disable.
  final ProviderId providerId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'providerId': providerId,
    if (meta != null) '_meta': meta!,
  };

  DisableProviderRequest copyWith({
    ProviderId? providerId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => DisableProviderRequest(
    providerId: providerId ?? this.providerId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DisableProviderRequest &&
          AcpJson.deepEquals(other.providerId, providerId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(providerId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'DisableProviderRequest(providerId: $providerId, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Response to `providers/disable`.
final class DisableProviderResponse {
  const DisableProviderResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory DisableProviderResponse.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static DisableProviderResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => DisableProviderResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  DisableProviderResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => DisableProviderResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DisableProviderResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'DisableProviderResponse(meta: $meta)';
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

/// Elicitation capabilities supported by the client.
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

  /// Whether the client supports form-based elicitation.
  ///
  /// Optional. Omitted and `null` are equivalent and mean form support is not advertised.
  /// Supplying `{}` explicitly advertises form support.
  final ElicitationFormCapabilities? form;

  /// Whether the client supports URL-based elicitation.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise support.
  /// Supplying `{}` means the client supports URL-based elicitation.
  final ElicitationUrlCapabilities? url;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    return ElicitationContentValueUnknown(json);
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

/// Forward-compatible fallback for unrecognized [ElicitationContentValue] values.
final class ElicitationContentValueUnknown extends ElicitationContentValue {
  const ElicitationContentValueUnknown(this.rawJson);

  final Object? rawJson;

  @override
  Object? toJson() => rawJson;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElicitationContentValueUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'ElicitationContentValueUnknown($rawJson)';
}

/// Form-based elicitation capabilities.
///
/// Supplying `{}` means the client supports form-based elicitation.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Form-based elicitation mode where the client renders a form from the provided schema.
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

  /// The request this elicitation is tied to.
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
    this.typeField = const ElicitationSchemaType('object'),
    this.title,
    this.properties = const <String, ElicitationPropertySchema>{},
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
    typeField: AcpJson.readWithDefault<ElicitationSchemaType>(
      map,
      'type',
      ElicitationSchemaType.fromJson,
      () => const ElicitationSchemaType('object'),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    properties: AcpJson.readWithDefault<Map<String, ElicitationPropertySchema>>(
      map,
      'properties',
      (v, p) => AcpJson.expectMapOf<ElicitationPropertySchema>(
        v,
        ElicitationPropertySchema.fromJson,
        path: p,
      ),
      () => const <String, ElicitationPropertySchema>{},
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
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

  /// Type discriminator. Always `"object"`.
  final ElicitationSchemaType typeField;

  /// Optional title for the schema.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Property definitions (MUST be primitive types).
  final Map<String, ElicitationPropertySchema> properties;

  /// List of required property names.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no property names are required.
  final List<String>? requiredField;

  /// Optional description of what this schema represents.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no schema description is provided.
  final String? description;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// This is useful when an agent receives an elicitation from an MCP server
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
/// Supplying `{}` means the client supports URL-based elicitation.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// URL-based elicitation mode where the client directs the user to a URL.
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
    this.annotations,
    required this.resource,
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
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    resource: AcpJson.readRequired<EmbeddedResourceResource>(
      map,
      'resource',
      EmbeddedResourceResource.fromJson,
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
    'annotations',
    'resource',
    '_meta',
  };

  /// Optional annotations that help clients decide how to display or route this content.
  final Annotations? annotations;

  /// Embedded resource payload, either text or binary data.
  final EmbeddedResourceResource resource;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (annotations != null) 'annotations': annotations!.toJson(),
    'resource': resource.toJson(),
    if (meta != null) '_meta': meta!,
  };

  EmbeddedResource copyWith({
    Object? annotations = acpUnset,
    EmbeddedResourceResource? resource,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => EmbeddedResource(
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    resource: resource ?? this.resource,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmbeddedResource &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.resource, resource) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(resource),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'EmbeddedResource(annotations: $annotations, resource: $resource, meta: $meta)';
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

  /// Human-readable title for this option.
  final String title;

  /// Human-readable description.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is provided.
  final String? description;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// An environment variable to set when launching an MCP server.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    data: map['data'],
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'code', 'message', 'data'};

  /// A number indicating the error type that occurred.
  /// This MUST be an integer as defined in the JSON-RPC specification.
  final ErrorCode code;

  /// A string providing a short description of the error.
  /// The message SHOULD be limited to a concise single sentence.
  final String message;

  /// Optional primitive or structured value that contains additional information about the error.
  /// This may include debugging information or context-specific details.
  final Object? data;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'code': code.toJson(),
    'message': message,
    if (data != null) 'data': data!,
  };

  Error copyWith({
    ErrorCode? code,
    String? message,
    Object? data = acpUnset,
    Map<String, Object?>? extra,
  }) => Error(
    code: code ?? this.code,
    message: message ?? this.message,
    data: identical(data, acpUnset) ? this.data : data as Object?,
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

  /// **Invalid params**: Invalid method parameter(s).
  static const ErrorCode invalidParams = ErrorCode(-32602);

  /// **Internal error**: Internal JSON-RPC error.
  static const ErrorCode internalError = ErrorCode(-32603);

  /// **Request cancelled**: Execution of the method was aborted either due to a cancellation request from the caller or
  /// because of resource constraints or shutdown.
  static const ErrorCode requestCancelled = ErrorCode(-32800);

  /// **Authentication required**: Authentication is required before this operation can be performed.
  static const ErrorCode authenticationRequired = ErrorCode(-32000);

  /// **Resource not found**: A given resource, such as a session or file, was not found.
  static const ErrorCode resourceNotFound = ErrorCode(-32002);

  /// **Quota exceeded**: A quota limit was reached. Its `data` can carry `poolId`, `meterId`, and `resetsAt`.
  ///
  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  static const ErrorCode quotaExceeded = ErrorCode(-32003);

  /// **Overloaded**: The receiver cannot handle the request now because it, or a service it depends on,
  /// is at capacity. A later attempt can succeed.
  ///
  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  static const ErrorCode overloaded = ErrorCode(-32004);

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
    quotaExceeded,
    overloaded,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  int toJson() => value;
}

/// Details of a failure that ended a child's foreground work.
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
  /// Optional. Omitted or `null` both mean the agent is not reporting failure details.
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
/// Extension notifications provide a way to send one-way messages for custom functionality
/// while maintaining protocol compatibility.
///
/// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
typedef ExtNotification = Object?;

/// Allows for sending an arbitrary request that is not part of the ACP spec.
/// Extension methods provide a way to add custom functionality while maintaining
/// protocol compatibility.
///
/// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
typedef ExtRequest = Object?;

/// Allows for sending an arbitrary response to an extension request that is not part of the ACP spec.
/// Extension methods provide a way to add custom functionality while maintaining
/// protocol compatibility.
///
/// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
typedef ExtResponse = Object?;

/// File system capabilities that a client may support.
///
/// See protocol docs: [FileSystem](https://agentclientprotocol.com/protocol/v1/draft/initialization#file-system)
final class FileSystemCapabilities {
  const FileSystemCapabilities({
    this.readTextFile = false,
    this.writeTextFile = false,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory FileSystemCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static FileSystemCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => FileSystemCapabilities(
    readTextFile: AcpJson.readWithDefault<bool>(
      map,
      'readTextFile',
      AcpJson.expectBool,
      () => false,
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    writeTextFile: AcpJson.readWithDefault<bool>(
      map,
      'writeTextFile',
      AcpJson.expectBool,
      () => false,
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
    'readTextFile',
    'writeTextFile',
    '_meta',
  };

  /// Whether the Client supports `fs/read_text_file` requests.
  final bool readTextFile;

  /// Whether the Client supports `fs/write_text_file` requests.
  final bool writeTextFile;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'readTextFile': readTextFile,
    'writeTextFile': writeTextFile,
    if (meta != null) '_meta': meta!,
  };

  FileSystemCapabilities copyWith({
    bool? readTextFile,
    bool? writeTextFile,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => FileSystemCapabilities(
    readTextFile: readTextFile ?? this.readTextFile,
    writeTextFile: writeTextFile ?? this.writeTextFile,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileSystemCapabilities &&
          AcpJson.deepEquals(other.readTextFile, readTextFile) &&
          AcpJson.deepEquals(other.writeTextFile, writeTextFile) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(readTextFile),
    AcpJson.deepHash(writeTextFile),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'FileSystemCapabilities(readTextFile: $readTextFile, writeTextFile: $writeTextFile, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Parameters for [forking a session](https://agentclientprotocol.com/protocol/v1/draft/session-fork)
/// with an Agent that advertises `sessionCapabilities.fork`.
///
/// The new session starts with all of the source session's history before the
/// fork point and nothing after it.
///
/// Forking leaves the source session and its cursors unchanged. The new
/// session does not inherit those cursors. If the same `cursorId` appears
/// in both sessions, it identifies a separate cursor in each.
final class ForkSessionRequest {
  const ForkSessionRequest({
    required this.sessionId,
    this.cursorId,
    required this.cwd,
    this.additionalDirectories = const <String>[],
    this.mcpServers = const <McpServer>[],
    this.systemPrompt,
    this.configOptions = const <InitialSessionConfigOption>[],
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ForkSessionRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ForkSessionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ForkSessionRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    cursorId: AcpJson.readOptional<CursorId>(
      map,
      'cursorId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    cwd: AcpJson.readRequired<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<String>>(
      map,
      'additionalDirectories',
      AcpJson.expectStringList,
      () => const <String>[],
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
    'sessionId',
    'cursorId',
    'cwd',
    'additionalDirectories',
    'mcpServers',
    'systemPrompt',
    'configOptions',
    '_meta',
  };

  /// The ID of the source session.
  final SessionId sessionId;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// The ID of the cursor that marks the fork point. The fork point stays
  /// fixed as the source session continues.
  ///
  /// Optional. Omitted and `null` are equivalent. The Agent MUST NOT reject
  /// a request solely because it has no `cursorId`.
  ///
  /// Without a `cursorId`, the Agent chooses the fork point and SHOULD use
  /// the latest available position. When no work is running, this is the
  /// end of the history the Agent holds for the source session.
  ///
  /// Clients SHOULD send a `cursorId` when they have a cursor that advertises
  /// `capabilities.fork` for the position they want.
  /// Clients MUST only send the ID of a cursor that the Agent announced on the
  /// source session and that currently advertises `capabilities.fork`. The Agent
  /// rejects any other ID with `-32602` (Invalid params).
  final CursorId? cursorId;

  /// The working directory for this session. Must be an absolute path.
  final String cwd;

  /// Additional workspace roots to activate for this session. Each path MUST be absolute.
  ///
  /// When omitted or empty, no additional roots are activated. When non-empty,
  /// this is the complete resulting additional-root list for the forked
  /// session.
  final List<String> additionalDirectories;

  /// List of MCP servers to connect to for this session.
  final List<McpServer> mcpServers;

  /// System-level instructions for the forked session.
  ///
  /// Optional. Omitted and `null` are equivalent. The Agent MAY then keep a
  /// system prompt it stored with the source session or use its default
  /// instructions. Clients MUST only send this when the Agent advertises
  /// `sessionCapabilities.systemPrompt`, and SHOULD send the same value they used
  /// for the source session.
  final SystemPrompt? systemPrompt;

  /// Initial values for the forked session's configuration options.
  ///
  /// Clients MUST NOT send `configOptions` unless the Agent advertises
  /// `sessionCapabilities.options`. When they include the field, they MUST send an
  /// array. Omit it or send `[]` to use the configuration the fork would otherwise start
  /// with.
  ///
  /// The Agent applies the entries in order to the fork's starting configuration, as if
  /// the Client had called `session/set_config_option` once per entry after setup.
  ///
  /// The Agent MUST reject the request with `-32602` (Invalid params) if an entry does not
  /// match the schema or two entries have the same `configId`. It MUST ignore an entry if
  /// the `configId` is unknown, the `type` does not match the option, or the option does
  /// not accept the value at that point.
  ///
  /// The Agent MUST return the values the session actually has in `configOptions` in the
  /// response. It SHOULD NOT send `config_option_update` notifications for these entries.
  /// It SHOULD NOT send other `session/update` notifications caused by these entries
  /// before it responds.
  final List<InitialSessionConfigOption> configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (cursorId != null) 'cursorId': cursorId!,
    'cwd': cwd,
    'additionalDirectories': additionalDirectories,
    'mcpServers': mcpServers.map<Object?>((item) => item.toJson()).toList(),
    if (systemPrompt != null) 'systemPrompt': systemPrompt!.toJson(),
    'configOptions': configOptions
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  ForkSessionRequest copyWith({
    SessionId? sessionId,
    Object? cursorId = acpUnset,
    String? cwd,
    List<String>? additionalDirectories,
    List<McpServer>? mcpServers,
    Object? systemPrompt = acpUnset,
    List<InitialSessionConfigOption>? configOptions,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ForkSessionRequest(
    sessionId: sessionId ?? this.sessionId,
    cursorId: identical(cursorId, acpUnset)
        ? this.cursorId
        : cursorId as CursorId?,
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
      (other is ForkSessionRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.cursorId, cursorId) &&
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
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(cursorId),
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
      'ForkSessionRequest(sessionId: $sessionId, cursorId: $cursorId, cwd: $cwd, additionalDirectories: $additionalDirectories, mcpServers: $mcpServers, systemPrompt: $systemPrompt, configOptions: $configOptions, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Result of `session/fork`. The new session is active on this connection.
///
/// The response does not include the copied history. If the Agent supports
/// `loadSession`, the Client can call `session/load` with the new session's ID
/// to replay that history.
final class ForkSessionResponse {
  const ForkSessionResponse({
    required this.sessionId,
    this.modes,
    this.configOptions,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ForkSessionResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ForkSessionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ForkSessionResponse(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    modes: AcpJson.readOptional<SessionModeState>(
      map,
      'modes',
      SessionModeState.fromJson,
      parentPath: path,
      defaultOnError: true,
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
    'modes',
    'configOptions',
    '_meta',
  };

  /// The ID of the new session.
  final SessionId sessionId;

  /// Initial mode state if supported by the Agent
  ///
  /// See protocol docs: [Session Modes](https://agentclientprotocol.com/protocol/v1/draft/session-modes)
  final SessionModeState? modes;

  /// Initial session configuration options if supported by the Agent.
  final List<SessionConfigOption>? configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (modes != null) 'modes': modes!.toJson(),
    if (configOptions != null)
      'configOptions': configOptions!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  ForkSessionResponse copyWith({
    SessionId? sessionId,
    Object? modes = acpUnset,
    Object? configOptions = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ForkSessionResponse(
    sessionId: sessionId ?? this.sessionId,
    modes: identical(modes, acpUnset) ? this.modes : modes as SessionModeState?,
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as List<SessionConfigOption>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ForkSessionResponse &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.modes, modes) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(modes),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ForkSessionResponse(sessionId: $sessionId, modes: $modes, configOptions: $configOptions, meta: $meta)';
}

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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Foreground work is not in progress. The parent can give the child more work.
///
/// An omitted or `null` `stopReason` means not reported.
sealed class IdleStateUpdate {
  const IdleStateUpdate();

  /// The _meta property is reserved by ACP for additional metadata.
  /// Implementations MUST NOT make assumptions about values at these keys.
  /// Optional. Omitted and `null` mean no metadata for this state snapshot.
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

/// The work ended successfully.
final class IdleStateUpdateEndTurn extends IdleStateUpdate {
  const IdleStateUpdateEndTurn({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateEndTurn.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateEndTurn(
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

  static const Set<String> _knownKeys = <String>{'stopReason', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'end_turn';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
    'stopReason': 'end_turn',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateEndTurn &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'IdleStateUpdateEndTurn(meta: $meta, extra: $extra)';
}

/// The work ended because the agent reached the maximum number of tokens.
final class IdleStateUpdateMaxTokens extends IdleStateUpdate {
  const IdleStateUpdateMaxTokens({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateMaxTokens.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateMaxTokens(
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

  static const Set<String> _knownKeys = <String>{'stopReason', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'max_tokens';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
    'stopReason': 'max_tokens',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateMaxTokens &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'IdleStateUpdateMaxTokens(meta: $meta, extra: $extra)';
}

/// The work ended because the agent reached the maximum number of allowed
/// agent requests.
final class IdleStateUpdateMaxTurnRequests extends IdleStateUpdate {
  const IdleStateUpdateMaxTurnRequests({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateMaxTurnRequests.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateMaxTurnRequests(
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

  static const Set<String> _knownKeys = <String>{'stopReason', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'max_turn_requests';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
    'stopReason': 'max_turn_requests',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateMaxTurnRequests &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'IdleStateUpdateMaxTurnRequests(meta: $meta, extra: $extra)';
}

/// The work ended because the agent refused to continue.
final class IdleStateUpdateRefusal extends IdleStateUpdate {
  const IdleStateUpdateRefusal({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateRefusal.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateRefusal(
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

  static const Set<String> _knownKeys = <String>{'stopReason', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'refusal';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
    'stopReason': 'refusal',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateRefusal &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'IdleStateUpdateRefusal(meta: $meta, extra: $extra)';
}

/// The work was cancelled.
final class IdleStateUpdateCancelled extends IdleStateUpdate {
  const IdleStateUpdateCancelled({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateCancelled.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateCancelled(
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

  static const Set<String> _knownKeys = <String>{'stopReason', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'cancelled';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
    'stopReason': 'cancelled',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateCancelled &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'IdleStateUpdateCancelled(meta: $meta, extra: $extra)';
}

/// The work ended because something failed.
final class IdleStateUpdateError extends IdleStateUpdate {
  const IdleStateUpdateError({
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateError.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateError(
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

  static const Set<String> _delegatedOmitKeys = <String>{'stopReason', '_meta'};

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
    if (meta != null) '_meta': meta!,
    'stopReason': 'error',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateError &&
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
      'IdleStateUpdateError(meta: $meta, value: $value, extra: $extra)';
}

/// No stop reason: `stopReason` is omitted or `null`.
final class IdleStateUpdateNone extends IdleStateUpdate {
  const IdleStateUpdateNone({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory IdleStateUpdateNone.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return IdleStateUpdateNone(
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

  static const Set<String> _knownKeys = <String>{'stopReason', '_meta'};

  @override
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  String? get discriminator => null;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdleStateUpdateNone &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'IdleStateUpdateNone(meta: $meta, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [IdleStateUpdate] variants.
final class IdleStateUpdateUnknown extends IdleStateUpdate {
  const IdleStateUpdateUnknown({
    this.meta,
    this.discriminator,
    required this.rawJson,
  });

  factory IdleStateUpdateUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    final rawTag = map['stopReason'];
    return IdleStateUpdateUnknown(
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
    this.annotations,
    required this.data,
    required this.mimeType,
    this.uri,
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
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    data: AcpJson.readRequired<String>(
      map,
      'data',
      AcpJson.expectString,
      parentPath: path,
    ),
    mimeType: AcpJson.readRequired<String>(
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
    'annotations',
    'data',
    'mimeType',
    'uri',
    '_meta',
  };

  /// Optional annotations that help clients decide how to display or route this content.
  final Annotations? annotations;

  /// Base64-encoded media payload.
  final String data;

  /// MIME type describing the encoded media payload.
  final String mimeType;

  /// URI associated with this resource or media payload.
  final String? uri;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (annotations != null) 'annotations': annotations!.toJson(),
    'data': data,
    'mimeType': mimeType,
    if (uri != null) 'uri': uri!,
    if (meta != null) '_meta': meta!,
  };

  ImageContent copyWith({
    Object? annotations = acpUnset,
    String? data,
    String? mimeType,
    Object? uri = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ImageContent(
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    data: data ?? this.data,
    mimeType: mimeType ?? this.mimeType,
    uri: identical(uri, acpUnset) ? this.uri : uri as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImageContent &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.data, data) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.uri, uri) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(data),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(uri),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ImageContent(annotations: $annotations, data: $data, mimeType: $mimeType, uri: $uri, meta: $meta)';
}

/// Metadata about the implementation of the client or agent.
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

  /// Intended for programmatic or logical use, but can be used as a display
  /// name fallback if title isn't present.
  final String name;

  /// Intended for UI and end-user contexts and optimized to be human-readable
  /// and easily understood.
  ///
  /// If not provided, the name SHOULD be used for display.
  final String? title;

  /// Version of the implementation. Can be displayed to the user or used
  /// for debugging or metrics purposes. (e.g. "1.0.0").
  final String version;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// An initial value for a config option, sent in `configOptions` on a session setup request.
///
/// An entry has the parameters of `session/set_config_option` without `sessionId`. The Agent
/// MUST ignore an entry with an unknown `configId`, a `type` that does not match the option,
/// or a value that is not allowed. Unlike `session/set_config_option`, it does not reject the
/// request.
///
/// Clients MUST NOT send `type: "boolean"` entries unless they advertised
/// `clientCapabilities.session.configOptions.boolean`.
///
/// See protocol docs: [Initial values](https://agentclientprotocol.com/protocol/v1/draft/session-config-options#initial-values)
sealed class InitialSessionConfigOption {
  const InitialSessionConfigOption();

  /// The ID of the configuration option to set.
  SessionConfigId get configId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
      case 'boolean':
        return InitialSessionConfigOptionBoolean.fromJson(map, path);
      default:
        if (tag == null) {
          try {
            return InitialSessionConfigOptionValueId.fromJson(map, path);
          } on AcpFormatException {
            // Try next fallback variant.
          }
        }
        return InitialSessionConfigOptionUnknown.fromJson(map, path);
    }
  }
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

/// A `SessionConfigValueId` string value.
///
/// This is the default when `type` is absent on the wire. Unknown `type`
/// values with string payloads also gracefully deserialize into this
/// variant.
final class InitialSessionConfigOptionValueId
    extends InitialSessionConfigOption {
  const InitialSessionConfigOptionValueId({
    required this.configId,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory InitialSessionConfigOptionValueId.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return InitialSessionConfigOptionValueId(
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
  String? get discriminator => null;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'configId': configId,
    if (meta != null) '_meta': meta!,
    'value': value,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InitialSessionConfigOptionValueId &&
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
      'InitialSessionConfigOptionValueId(configId: $configId, meta: $meta, value: $value, extra: $extra)';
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for `proxy/initialize`.
///
/// A conductor sends `proxy/initialize` instead of `initialize` to every component that has a
/// successor, which tells the component to run as a proxy. The params and the response are
/// the same as for `initialize`. A conductor sends `initialize` to the final agent.
///
/// The params carry the protocol version the conductor selected: the client's requested
/// version, unless the conductor supports only a lower one. Before answering successfully,
/// the proxy MUST forward an `initialize` request to its successor through `proxy/successor`.
///
/// See the [Proxy Chains RFD](https://agentclientprotocol.com/rfds/proxy-chains).
typedef InitializeProxyRequest = InitializeRequest;

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Response to `proxy/initialize`.
///
/// The same as the `initialize` response. The proxy builds it from its successor's
/// `initialize` response and answers with the capabilities of the chain from itself onward.
/// It MUST NOT change `protocolVersion`.
typedef InitializeProxyResponse = InitializeResponse;

/// Request parameters for the initialize method.
///
/// Sent by the client to establish connection and negotiate capabilities.
///
/// See protocol docs: [Initialization](https://agentclientprotocol.com/protocol/v1/draft/initialization)
final class InitializeRequest {
  const InitializeRequest({
    required this.protocolVersion,
    this.clientCapabilities = const ClientCapabilities(),
    this.clientInfo,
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
    clientCapabilities: AcpJson.readWithDefault<ClientCapabilities>(
      map,
      'clientCapabilities',
      ClientCapabilities.fromJson,
      () => const ClientCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    clientInfo: AcpJson.readOptional<Implementation>(
      map,
      'clientInfo',
      Implementation.fromJson,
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
    'clientCapabilities',
    'clientInfo',
    '_meta',
  };

  /// The latest protocol version supported by the client.
  final ProtocolVersion protocolVersion;

  /// Capabilities supported by the client.
  final ClientCapabilities clientCapabilities;

  /// Information about the Client name and version sent to the Agent.
  ///
  /// Note: in future versions of the protocol, this will be required.
  final Implementation? clientInfo;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'protocolVersion': protocolVersion,
    'clientCapabilities': clientCapabilities.toJson(),
    if (clientInfo != null) 'clientInfo': clientInfo!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  InitializeRequest copyWith({
    ProtocolVersion? protocolVersion,
    ClientCapabilities? clientCapabilities,
    Object? clientInfo = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => InitializeRequest(
    protocolVersion: protocolVersion ?? this.protocolVersion,
    clientCapabilities: clientCapabilities ?? this.clientCapabilities,
    clientInfo: identical(clientInfo, acpUnset)
        ? this.clientInfo
        : clientInfo as Implementation?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InitializeRequest &&
          AcpJson.deepEquals(other.protocolVersion, protocolVersion) &&
          AcpJson.deepEquals(other.clientCapabilities, clientCapabilities) &&
          AcpJson.deepEquals(other.clientInfo, clientInfo) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(protocolVersion),
    AcpJson.deepHash(clientCapabilities),
    AcpJson.deepHash(clientInfo),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'InitializeRequest(protocolVersion: $protocolVersion, clientCapabilities: $clientCapabilities, clientInfo: $clientInfo, meta: $meta)';
}

/// Response to the `initialize` method.
///
/// Contains the negotiated protocol version and agent capabilities.
///
/// See protocol docs: [Initialization](https://agentclientprotocol.com/protocol/v1/draft/initialization)
final class InitializeResponse {
  const InitializeResponse({
    required this.protocolVersion,
    this.agentCapabilities = const AgentCapabilities(),
    this.authMethods = const <AuthMethod>[],
    this.agentInfo,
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
    agentCapabilities: AcpJson.readWithDefault<AgentCapabilities>(
      map,
      'agentCapabilities',
      AgentCapabilities.fromJson,
      () => const AgentCapabilities(),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    authMethods: AcpJson.readWithDefault<List<AuthMethod>>(
      map,
      'authMethods',
      (v, p) => AcpJson.expectList<AuthMethod>(
        v,
        AuthMethod.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      () => const <AuthMethod>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    agentInfo: AcpJson.readOptional<Implementation>(
      map,
      'agentInfo',
      Implementation.fromJson,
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
    'agentCapabilities',
    'authMethods',
    'agentInfo',
    '_meta',
  };

  /// The protocol version the client specified if supported by the agent,
  /// or the latest protocol version supported by the agent.
  ///
  /// The client SHOULD disconnect, if it doesn't support this version.
  final ProtocolVersion protocolVersion;

  /// Capabilities supported by the agent.
  final AgentCapabilities agentCapabilities;

  /// Authentication methods supported by the agent.
  final List<AuthMethod> authMethods;

  /// Information about the Agent name and version sent to the Client.
  ///
  /// Note: in future versions of the protocol, this will be required.
  final Implementation? agentInfo;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'protocolVersion': protocolVersion,
    'agentCapabilities': agentCapabilities.toJson(),
    'authMethods': authMethods.map<Object?>((item) => item.toJson()).toList(),
    if (agentInfo != null) 'agentInfo': agentInfo!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  InitializeResponse copyWith({
    ProtocolVersion? protocolVersion,
    AgentCapabilities? agentCapabilities,
    List<AuthMethod>? authMethods,
    Object? agentInfo = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => InitializeResponse(
    protocolVersion: protocolVersion ?? this.protocolVersion,
    agentCapabilities: agentCapabilities ?? this.agentCapabilities,
    authMethods: authMethods ?? this.authMethods,
    agentInfo: identical(agentInfo, acpUnset)
        ? this.agentInfo
        : agentInfo as Implementation?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InitializeResponse &&
          AcpJson.deepEquals(other.protocolVersion, protocolVersion) &&
          AcpJson.deepEquals(other.agentCapabilities, agentCapabilities) &&
          AcpJson.deepEquals(other.authMethods, authMethods) &&
          AcpJson.deepEquals(other.agentInfo, agentInfo) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(protocolVersion),
    AcpJson.deepHash(agentCapabilities),
    AcpJson.deepHash(authMethods),
    AcpJson.deepHash(agentInfo),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'InitializeResponse(protocolVersion: $protocolVersion, agentCapabilities: $agentCapabilities, authMethods: $authMethods, agentInfo: $agentInfo, meta: $meta)';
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

  /// Optional title for the property.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Human-readable description.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Request to kill a terminal without releasing it.
final class KillTerminalRequest {
  const KillTerminalRequest({
    required this.sessionId,
    required this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory KillTerminalRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static KillTerminalRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => KillTerminalRequest(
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

  /// The session ID for this request.
  final SessionId sessionId;

  /// The ID of the terminal to kill.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'terminalId': terminalId,
    if (meta != null) '_meta': meta!,
  };

  KillTerminalRequest copyWith({
    SessionId? sessionId,
    TerminalId? terminalId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => KillTerminalRequest(
    sessionId: sessionId ?? this.sessionId,
    terminalId: terminalId ?? this.terminalId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KillTerminalRequest &&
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
      'KillTerminalRequest(sessionId: $sessionId, terminalId: $terminalId, meta: $meta)';
}

/// Response to `terminal/kill` method
final class KillTerminalResponse {
  const KillTerminalResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory KillTerminalResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static KillTerminalResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => KillTerminalResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  KillTerminalResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => KillTerminalResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KillTerminalResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'KillTerminalResponse(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for `providers/list`.
final class ListProvidersRequest {
  const ListProvidersRequest({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ListProvidersRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ListProvidersRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ListProvidersRequest(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ListProvidersRequest copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ListProvidersRequest(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListProvidersRequest &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ListProvidersRequest(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Response to `providers/list`.
final class ListProvidersResponse {
  const ListProvidersResponse({
    required this.providers,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ListProvidersResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ListProvidersResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ListProvidersResponse(
    providers: AcpJson.readRequired<List<ProviderInfo>>(
      map,
      'providers',
      (v, p) =>
          AcpJson.expectList<ProviderInfo>(v, ProviderInfo.fromJson, path: p),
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

  static const Set<String> _knownKeys = <String>{'providers', '_meta'};

  /// Configurable providers with current routing info suitable for UI display.
  final List<ProviderInfo> providers;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'providers': providers.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  ListProvidersResponse copyWith({
    List<ProviderInfo>? providers,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ListProvidersResponse(
    providers: providers ?? this.providers,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListProvidersResponse &&
          AcpJson.deepEquals(other.providers, providers) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(providers),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ListProvidersResponse(providers: $providers, meta: $meta)';
}

/// Request parameters for listing existing sessions.
///
/// Only available if the Agent supports the `sessionCapabilities.list` capability.
final class ListSessionsRequest {
  const ListSessionsRequest({
    this.cwd,
    this.cursor,
    this.archived,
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
    cwd: AcpJson.readOptional<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    cursor: AcpJson.readOptional<String>(
      map,
      'cursor',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    archived: AcpJson.readOptional<SessionArchiveFilter>(
      map,
      'archived',
      SessionArchiveFilter.fromJson,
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
    'cursor',
    'archived',
    '_meta',
  };

  /// Filter sessions by working directory. Must be an absolute path.
  final String? cwd;

  /// Opaque cursor token from a previous response's nextCursor field for cursor-based pagination
  final String? cursor;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Filter sessions by archive state.
  ///
  /// Optional. Omitted and `null` are equivalent and mean `exclude`. Only send this when
  /// the Agent advertises the `sessionCapabilities.archive` capability. The filter combines with `cwd` and
  /// applies before pagination. Clients keep the same value when following `nextCursor`.
  final SessionArchiveFilter? archived;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (cwd != null) 'cwd': cwd!,
    if (cursor != null) 'cursor': cursor!,
    if (archived != null) 'archived': archived!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ListSessionsRequest copyWith({
    Object? cwd = acpUnset,
    Object? cursor = acpUnset,
    Object? archived = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ListSessionsRequest(
    cwd: identical(cwd, acpUnset) ? this.cwd : cwd as String?,
    cursor: identical(cursor, acpUnset) ? this.cursor : cursor as String?,
    archived: identical(archived, acpUnset)
        ? this.archived
        : archived as SessionArchiveFilter?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListSessionsRequest &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(other.cursor, cursor) &&
          AcpJson.deepEquals(other.archived, archived) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(cursor),
    AcpJson.deepHash(archived),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ListSessionsRequest(cwd: $cwd, cursor: $cursor, archived: $archived, meta: $meta)';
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
    nextCursor: AcpJson.readOptional<String>(
      map,
      'nextCursor',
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
    'sessions',
    'nextCursor',
    '_meta',
  };

  /// Array of session information objects
  final List<SessionInfo> sessions;

  /// Opaque cursor token. If present, pass this in the next request's cursor parameter
  /// to fetch the next page. If absent, there are no more results.
  final String? nextCursor;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
        : nextCursor as String?,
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Well-known API protocol identifiers for LLM providers.
///
/// Agents and clients MUST handle unknown protocol identifiers gracefully.
///
/// Protocol names beginning with `_` are free for custom use, like other ACP extension methods.
/// Protocol names that do not begin with `_` are reserved for the ACP spec.
extension type const LlmProtocol(String value) {
  factory LlmProtocol.fromJson(Object? json, [String path = r'$']) =>
      LlmProtocol(AcpJson.expectString(json, path));

  /// Anthropic API protocol.
  static const LlmProtocol anthropic = LlmProtocol('anthropic');

  /// OpenAI API protocol.
  static const LlmProtocol openai = LlmProtocol('openai');

  /// Azure OpenAI API protocol.
  static const LlmProtocol azure = LlmProtocol('azure');

  /// Google Vertex AI API protocol.
  static const LlmProtocol vertex = LlmProtocol('vertex');

  /// AWS Bedrock API protocol.
  static const LlmProtocol bedrock = LlmProtocol('bedrock');

  /// All specification-defined values for [LlmProtocol].
  static const List<LlmProtocol> values = <LlmProtocol>[
    anthropic,
    openai,
    azure,
    vertex,
    bedrock,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// Request parameters for loading an existing session.
///
/// Only available if the Agent supports the `loadSession` capability.
///
/// See protocol docs: [Loading Sessions](https://agentclientprotocol.com/protocol/v1/draft/session-setup#loading-sessions)
final class LoadSessionRequest {
  const LoadSessionRequest({
    this.mcpServers = const <McpServer>[],
    required this.cwd,
    this.additionalDirectories = const <String>[],
    required this.sessionId,
    this.systemPrompt,
    this.configOptions = const <InitialSessionConfigOption>[],
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory LoadSessionRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LoadSessionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LoadSessionRequest(
    mcpServers: AcpJson.readRequired<List<McpServer>>(
      map,
      'mcpServers',
      (v, p) => AcpJson.expectList<McpServer>(v, McpServer.fromJson, path: p),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
      defaultValue: () => const <McpServer>[],
    ),
    cwd: AcpJson.readRequired<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<String>>(
      map,
      'additionalDirectories',
      AcpJson.expectStringList,
      () => const <String>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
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
    'mcpServers',
    'cwd',
    'additionalDirectories',
    'sessionId',
    'systemPrompt',
    'configOptions',
    '_meta',
  };

  /// List of MCP servers to connect to for this session.
  final List<McpServer> mcpServers;

  /// The working directory for this session. Must be an absolute path.
  final String cwd;

  /// Additional workspace roots to activate for this session. Each path MUST be absolute.
  ///
  /// When omitted or empty, no additional roots are activated. When non-empty,
  /// this is the complete resulting additional-root list for the loaded
  /// session. It MAY differ from any previously used or reported list as long as
  /// the request `cwd` matches the session's `cwd`.
  final List<String> additionalDirectories;

  /// The ID of the session to load.
  final SessionId sessionId;

  /// System-level instructions for the loaded session.
  ///
  /// Optional. Omitted and `null` are equivalent. The Agent MAY then keep a
  /// system prompt it stored with the session or use its default instructions.
  /// Clients MUST only send this when the Agent advertises
  /// `sessionCapabilities.systemPrompt`, and SHOULD send the same value they used
  /// when the session was created.
  final SystemPrompt? systemPrompt;

  /// Initial values for the loaded session's configuration options.
  ///
  /// Clients MUST NOT send `configOptions` unless the Agent advertises
  /// `sessionCapabilities.options`. When they include the field, they MUST send an
  /// array. Omit it or send `[]` to use the session's restored values.
  ///
  /// The Agent applies the entries in order, as if the Client had called
  /// `session/set_config_option` once per entry after setup.
  ///
  /// The Agent MUST reject the request with `-32602` (Invalid params) if an entry does not
  /// match the schema or two entries have the same `configId`. It MUST ignore an entry if
  /// the `configId` is unknown, the `type` does not match the option, or the option does
  /// not accept the value at that point.
  ///
  /// The Agent MUST return the values the session actually has in `configOptions` in the
  /// response. It SHOULD NOT send `config_option_update` notifications for these entries.
  final List<InitialSessionConfigOption> configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'mcpServers': mcpServers.map<Object?>((item) => item.toJson()).toList(),
    'cwd': cwd,
    'additionalDirectories': additionalDirectories,
    'sessionId': sessionId,
    if (systemPrompt != null) 'systemPrompt': systemPrompt!.toJson(),
    'configOptions': configOptions
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  LoadSessionRequest copyWith({
    List<McpServer>? mcpServers,
    String? cwd,
    List<String>? additionalDirectories,
    SessionId? sessionId,
    Object? systemPrompt = acpUnset,
    List<InitialSessionConfigOption>? configOptions,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LoadSessionRequest(
    mcpServers: mcpServers ?? this.mcpServers,
    cwd: cwd ?? this.cwd,
    additionalDirectories: additionalDirectories ?? this.additionalDirectories,
    sessionId: sessionId ?? this.sessionId,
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
      (other is LoadSessionRequest &&
          AcpJson.deepEquals(other.mcpServers, mcpServers) &&
          AcpJson.deepEquals(other.cwd, cwd) &&
          AcpJson.deepEquals(
            other.additionalDirectories,
            additionalDirectories,
          ) &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.systemPrompt, systemPrompt) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(mcpServers),
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(systemPrompt),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'LoadSessionRequest(mcpServers: $mcpServers, cwd: $cwd, additionalDirectories: $additionalDirectories, sessionId: $sessionId, systemPrompt: $systemPrompt, configOptions: $configOptions, meta: $meta)';
}

/// Response from loading an existing session.
final class LoadSessionResponse {
  const LoadSessionResponse({
    this.modes,
    this.configOptions,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory LoadSessionResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LoadSessionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LoadSessionResponse(
    modes: AcpJson.readOptional<SessionModeState>(
      map,
      'modes',
      SessionModeState.fromJson,
      parentPath: path,
      defaultOnError: true,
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
    'modes',
    'configOptions',
    '_meta',
  };

  /// Initial mode state if supported by the Agent
  ///
  /// See protocol docs: [Session Modes](https://agentclientprotocol.com/protocol/v1/draft/session-modes)
  final SessionModeState? modes;

  /// Initial session configuration options if supported by the Agent.
  final List<SessionConfigOption>? configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (modes != null) 'modes': modes!.toJson(),
    if (configOptions != null)
      'configOptions': configOptions!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  LoadSessionResponse copyWith({
    Object? modes = acpUnset,
    Object? configOptions = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LoadSessionResponse(
    modes: identical(modes, acpUnset) ? this.modes : modes as SessionModeState?,
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as List<SessionConfigOption>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoadSessionResponse &&
          AcpJson.deepEquals(other.modes, modes) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(modes),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'LoadSessionResponse(modes: $modes, configOptions: $configOptions, meta: $meta)';
}

/// Logout capabilities supported by the agent.
///
/// Supplying `{}` means the agent supports the logout method.
final class LogoutCapabilities {
  const LogoutCapabilities({this.meta, this.extra = const <String, Object?>{}});

  factory LogoutCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LogoutCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LogoutCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  LogoutCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LogoutCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogoutCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'LogoutCapabilities(meta: $meta)';
}

/// Request parameters for the logout method.
///
/// Terminates the current authenticated session.
final class LogoutRequest {
  const LogoutRequest({this.meta, this.extra = const <String, Object?>{}});

  factory LogoutRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LogoutRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LogoutRequest(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  LogoutRequest copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LogoutRequest(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogoutRequest &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'LogoutRequest(meta: $meta)';
}

/// Response to the `logout` method.
final class LogoutResponse {
  const LogoutResponse({this.meta, this.extra = const <String, Object?>{}});

  factory LogoutResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static LogoutResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => LogoutResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  LogoutResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => LogoutResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogoutResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'LogoutResponse(meta: $meta)';
}

/// MCP capabilities supported by the agent
final class McpCapabilities {
  const McpCapabilities({
    this.http = false,
    this.sse = false,
    this.acp = false,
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
    http: AcpJson.readWithDefault<bool>(
      map,
      'http',
      AcpJson.expectBool,
      () => false,
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    sse: AcpJson.readWithDefault<bool>(
      map,
      'sse',
      AcpJson.expectBool,
      () => false,
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    acp: AcpJson.readWithDefault<bool>(
      map,
      'acp',
      AcpJson.expectBool,
      () => false,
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

  static const Set<String> _knownKeys = <String>{'http', 'sse', 'acp', '_meta'};

  /// Agent supports `http` MCP servers.
  final bool http;

  /// Agent supports `sse` MCP servers.
  final bool sse;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Agent supports `acp` MCP servers.
  final bool acp;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'http': http,
    'sse': sse,
    'acp': acp,
    if (meta != null) '_meta': meta!,
  };

  McpCapabilities copyWith({
    bool? http,
    bool? sse,
    bool? acp,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => McpCapabilities(
    http: http ?? this.http,
    sse: sse ?? this.sse,
    acp: acp ?? this.acp,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpCapabilities &&
          AcpJson.deepEquals(other.http, http) &&
          AcpJson.deepEquals(other.sse, sse) &&
          AcpJson.deepEquals(other.acp, acp) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(http),
    AcpJson.deepHash(sse),
    AcpJson.deepHash(acp),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'McpCapabilities(http: $http, sse: $sse, acp: $acp, meta: $meta)';
}

/// **UNSTABLE**
///
/// An inner MCP error, distinct from an outer ACP binding or runtime error.
///
/// `code` and `message` are required and non-null. `data` is optional.
/// Explicit `null` is preserved separately from an omitted key.
final class McpError {
  const McpError({
    required this.code,
    required this.message,
    this.data,
    this.extra = const <String, Object?>{},
  });

  factory McpError.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static McpError _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => McpError(
    code: AcpJson.readRequired<int>(
      map,
      'code',
      AcpJson.expectInt,
      parentPath: path,
    ),
    message: AcpJson.readRequired<String>(
      map,
      'message',
      AcpJson.expectString,
      parentPath: path,
    ),
    data: map['data'],
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'code', 'message', 'data'};

  /// Inner MCP error code. Never an ACP error code.
  final int code;

  /// Inner MCP error message.
  final String message;

  /// Optional error data. Explicit null is retained.
  final Object? data;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'code': code,
    'message': message,
    if (data != null) 'data': data!,
  };

  McpError copyWith({
    int? code,
    String? message,
    Object? data = acpUnset,
    Map<String, Object?>? extra,
  }) => McpError(
    code: code ?? this.code,
    message: message ?? this.message,
    data: identical(data, acpUnset) ? this.data : data as Object?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpError &&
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
  String toString() => 'McpError(code: $code, message: $message, data: $data)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Identifies an inner MCP request active against a server on this ACP connection.
///
/// Generated by the caller and preserved unchanged by proxies. This is distinct
/// from the outer ACP JSON-RPC request ID.
typedef McpRequestId = String;

/// Configuration for connecting to an MCP (Model Context Protocol) server.
///
/// MCP servers provide tools and context that the agent can use when
/// processing prompts.
///
/// See protocol docs: [MCP Servers](https://agentclientprotocol.com/protocol/v1/draft/session-setup#mcp-servers)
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
      case 'sse':
        return McpServerSseVariant.fromJson(map, path);
      case 'acp':
        return McpServerAcpVariant.fromJson(map, path);
      default:
        if (tag == null) {
          try {
            return McpServerStdioVariant.fromJson(map, path);
          } on AcpFormatException {
            // Try next fallback variant.
          }
        }
        return McpServerUnknown.fromJson(map, path);
    }
  }
}

/// HTTP transport configuration
///
/// Only available when the Agent capabilities indicate `mcpCapabilities.http` is `true`.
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

/// SSE transport configuration
///
/// Only available when the Agent capabilities indicate `mcpCapabilities.sse` is `true`.
final class McpServerSseVariant extends McpServer {
  const McpServerSseVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory McpServerSseVariant.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return McpServerSseVariant(
      McpServerSse._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final McpServerSse value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'sse';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'sse',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerSseVariant &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'McpServerSseVariant(value: $value, extra: $extra)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// ACP transport configuration
///
/// Only available when the Agent capabilities indicate `mcpCapabilities.acp` is `true`.
/// The MCP server is provided by an ACP component and communicates over the ACP channel.
final class McpServerAcpVariant extends McpServer {
  const McpServerAcpVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory McpServerAcpVariant.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return McpServerAcpVariant(
      McpServerAcp._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'type'};

  final McpServerAcp value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'acp';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'type': 'acp',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerAcpVariant &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'McpServerAcpVariant(value: $value, extra: $extra)';
}

/// Stdio transport configuration
///
/// All Agents MUST support this transport.
final class McpServerStdioVariant extends McpServer {
  const McpServerStdioVariant(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory McpServerStdioVariant.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return McpServerStdioVariant(McpServerStdio._fromMap(map, path));
  }

  final McpServerStdio value;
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// ACP transport configuration for MCP.
///
/// The MCP server is provided by an ACP component and communicates over the ACP channel
/// using `mcp/message`.
final class McpServerAcp {
  const McpServerAcp({
    required this.name,
    required this.serverId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory McpServerAcp.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static McpServerAcp _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => McpServerAcp(
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    serverId: AcpJson.readRequired<McpServerAcpId>(
      map,
      'serverId',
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

  static const Set<String> _knownKeys = <String>{'name', 'serverId', '_meta'};

  /// Human-readable name identifying this MCP server.
  final String name;

  /// Unique identifier for this MCP server, generated by the component providing it.
  ///
  /// Providers MUST NOT reuse an ID for multiple ACP-transport MCP servers that are visible
  /// on the same ACP connection.
  final McpServerAcpId serverId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'name': name,
    'serverId': serverId,
    if (meta != null) '_meta': meta!,
  };

  McpServerAcp copyWith({
    String? name,
    McpServerAcpId? serverId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => McpServerAcp(
    name: name ?? this.name,
    serverId: serverId ?? this.serverId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerAcp &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.serverId, serverId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(name),
    AcpJson.deepHash(serverId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'McpServerAcp(name: $name, serverId: $serverId, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Unique identifier for an MCP server using the ACP transport.
///
/// The value is opaque and generated by the ACP component providing the MCP server. It is
/// used by `mcp/message` to route requests to the component that declared the server.
typedef McpServerAcpId = String;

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
    headers: AcpJson.readRequired<List<HttpHeader>>(
      map,
      'headers',
      (v, p) => AcpJson.expectList<HttpHeader>(v, HttpHeader.fromJson, path: p),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
      defaultValue: () => const <HttpHeader>[],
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

  /// Human-readable name identifying this MCP server.
  final String name;

  /// URL to the MCP server.
  final String url;

  /// HTTP headers to set when making requests to the MCP server.
  final List<HttpHeader> headers;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// SSE transport configuration for MCP.
final class McpServerSse {
  const McpServerSse({
    required this.name,
    required this.url,
    this.headers = const <HttpHeader>[],
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory McpServerSse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static McpServerSse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => McpServerSse(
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
    headers: AcpJson.readRequired<List<HttpHeader>>(
      map,
      'headers',
      (v, p) => AcpJson.expectList<HttpHeader>(v, HttpHeader.fromJson, path: p),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
      defaultValue: () => const <HttpHeader>[],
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

  /// Human-readable name identifying this MCP server.
  final String name;

  /// URL to the MCP server.
  final String url;

  /// HTTP headers to set when making requests to the MCP server.
  final List<HttpHeader> headers;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  McpServerSse copyWith({
    String? name,
    String? url,
    List<HttpHeader>? headers,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => McpServerSse(
    name: name ?? this.name,
    url: url ?? this.url,
    headers: headers ?? this.headers,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is McpServerSse &&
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
      'McpServerSse(name: $name, url: $url, headers: $headers, meta: $meta)';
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
    command: AcpJson.readRequired<String>(
      map,
      'command',
      AcpJson.expectString,
      parentPath: path,
    ),
    args: AcpJson.readRequired<List<String>>(
      map,
      'args',
      AcpJson.expectStringList,
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
      defaultValue: () => const <String>[],
    ),
    env: AcpJson.readRequired<List<EnvVariable>>(
      map,
      'env',
      (v, p) =>
          AcpJson.expectList<EnvVariable>(v, EnvVariable.fromJson, path: p),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
      defaultValue: () => const <EnvVariable>[],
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

  /// Human-readable name identifying this MCP server.
  final String name;

  /// Absolute path to the MCP server executable.
  final String command;

  /// Command-line arguments to pass to the MCP server.
  final List<String> args;

  /// Environment variables to set when launching the MCP server.
  final List<EnvVariable> env;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    String? command,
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

/// Unique identifier for a message within a session.
typedef MessageId = String;

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Notification parameters for `mcp/message`.
///
/// Sent by the provider to the consumer for an active request (including
/// subscription acknowledgements and updates). The outer envelope has no `id`.
final class MessageMcpNotification {
  const MessageMcpNotification({
    required this.serverId,
    required this.requestId,
    required this.method,
    this.params,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory MessageMcpNotification.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static MessageMcpNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => MessageMcpNotification(
    serverId: AcpJson.readRequired<McpServerAcpId>(
      map,
      'serverId',
      AcpJson.expectString,
      parentPath: path,
    ),
    requestId: AcpJson.readRequired<McpRequestId>(
      map,
      'requestId',
      AcpJson.expectString,
      parentPath: path,
    ),
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: AcpJson.readOptional<Map<String, Object?>>(
      map,
      'params',
      AcpJson.expectMap,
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
    'serverId',
    'requestId',
    'method',
    'params',
    '_meta',
  };

  /// The declared ACP MCP server handling the associated request.
  final McpServerAcpId serverId;

  /// The identifier of the active inner MCP request.
  final McpRequestId requestId;

  /// The inner MCP method name.
  final String method;

  /// Optional inner MCP params.
  ///
  /// If omitted or set to `null`, the inner MCP message has no params.
  final Map<String, Object?>? params;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'serverId': serverId,
    'requestId': requestId,
    'method': method,
    if (params != null) 'params': params!,
    if (meta != null) '_meta': meta!,
  };

  MessageMcpNotification copyWith({
    McpServerAcpId? serverId,
    McpRequestId? requestId,
    String? method,
    Object? params = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => MessageMcpNotification(
    serverId: serverId ?? this.serverId,
    requestId: requestId ?? this.requestId,
    method: method ?? this.method,
    params: identical(params, acpUnset)
        ? this.params
        : params as Map<String, Object?>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageMcpNotification &&
          AcpJson.deepEquals(other.serverId, serverId) &&
          AcpJson.deepEquals(other.requestId, requestId) &&
          AcpJson.deepEquals(other.method, method) &&
          AcpJson.deepEquals(other.params, params) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(serverId),
    AcpJson.deepHash(requestId),
    AcpJson.deepHash(method),
    AcpJson.deepHash(params),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'MessageMcpNotification(serverId: $serverId, requestId: $requestId, method: $method, params: $params, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for `mcp/message`.
///
/// `sessionId` and `toolCallId` name the session and tool call the request was
/// sent for. Both are optional. The provider can use `sessionId` to choose
/// which session the request runs for, and `toolCallId` to show the request
/// with the tool call that the Agent reports. Neither field grants
/// permission to run the request.
///
/// See RFD: [MCP-over-ACP](https://agentclientprotocol.com/rfds/mcp-over-acp#session-and-tool-call-attribution)
final class MessageMcpRequest {
  const MessageMcpRequest({
    required this.serverId,
    required this.requestId,
    required this.method,
    this.params,
    this.sessionId,
    this.toolCallId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory MessageMcpRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static MessageMcpRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => MessageMcpRequest(
    serverId: AcpJson.readRequired<McpServerAcpId>(
      map,
      'serverId',
      AcpJson.expectString,
      parentPath: path,
    ),
    requestId: AcpJson.readRequired<McpRequestId>(
      map,
      'requestId',
      AcpJson.expectString,
      parentPath: path,
    ),
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: AcpJson.readOptional<Map<String, Object?>>(
      map,
      'params',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: false,
    ),
    sessionId: AcpJson.readOptional<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    toolCallId: AcpJson.readOptional<ToolCallId>(
      map,
      'toolCallId',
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
    'serverId',
    'requestId',
    'method',
    'params',
    'sessionId',
    'toolCallId',
    '_meta',
  };

  /// The declared ACP MCP server receiving this request.
  final McpServerAcpId serverId;

  /// The caller-generated identifier for the inner MCP request.
  final McpRequestId requestId;

  /// The inner MCP method name.
  final String method;

  /// Optional inner MCP params.
  ///
  /// If omitted or set to `null`, the inner MCP message has no params.
  final Map<String, Object?>? params;

  /// The session whose work caused this request. It is the `sessionId` the
  /// Agent uses on `session/update` for that work. For a child session's work,
  /// that is the child's ID.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent supplied
  /// no session. The Agent SHOULD include it when it knows the session, and
  /// MUST NOT send another session's ID when it does not. A provider that
  /// needs the session to run the request MAY reject a request without it.
  final SessionId? sessionId;

  /// The tool call in that session that this request is part of. It is the
  /// `toolCallId` the Agent uses to report the call in `session/update`. The
  /// Agent SHOULD report the tool call before it sends the request.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent supplied
  /// no tool call. The Agent MUST NOT send it without `sessionId`. More than
  /// one request can name the same tool call.
  final ToolCallId? toolCallId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'serverId': serverId,
    'requestId': requestId,
    'method': method,
    if (params != null) 'params': params!,
    if (sessionId != null) 'sessionId': sessionId!,
    if (toolCallId != null) 'toolCallId': toolCallId!,
    if (meta != null) '_meta': meta!,
  };

  MessageMcpRequest copyWith({
    McpServerAcpId? serverId,
    McpRequestId? requestId,
    String? method,
    Object? params = acpUnset,
    Object? sessionId = acpUnset,
    Object? toolCallId = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => MessageMcpRequest(
    serverId: serverId ?? this.serverId,
    requestId: requestId ?? this.requestId,
    method: method ?? this.method,
    params: identical(params, acpUnset)
        ? this.params
        : params as Map<String, Object?>?,
    sessionId: identical(sessionId, acpUnset)
        ? this.sessionId
        : sessionId as SessionId?,
    toolCallId: identical(toolCallId, acpUnset)
        ? this.toolCallId
        : toolCallId as ToolCallId?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageMcpRequest &&
          AcpJson.deepEquals(other.serverId, serverId) &&
          AcpJson.deepEquals(other.requestId, requestId) &&
          AcpJson.deepEquals(other.method, method) &&
          AcpJson.deepEquals(other.params, params) &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(serverId),
    AcpJson.deepHash(requestId),
    AcpJson.deepHash(method),
    AcpJson.deepHash(params),
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'MessageMcpRequest(serverId: $serverId, requestId: $requestId, method: $method, params: $params, sessionId: $sessionId, toolCallId: $toolCallId, meta: $meta)';
}

/// **UNSTABLE**
///
/// The successful outer ACP `mcp/message` response carries exactly one
/// inner MCP outcome: an opaque result (including JSON null), or an MCP error.
/// Outer ACP errors are reserved for binding and runtime failures.
///
/// Both branches require their carrier key. An error MUST be a non-null object.
/// Unknown outer fields are ignored. Inner result and error fields are preserved.
/// Carrier `_meta` is optional. Omitted and `null` are equivalent.
/// Senders MUST include exactly one outcome.
sealed class MessageMcpResponse {
  const MessageMcpResponse();

  Map<String, Object?> toJson();

  factory MessageMcpResponse.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    if (map.containsKey('result')) {
      try {
        return MessageMcpResponseResult.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    if (map.containsKey('error')) {
      try {
        return MessageMcpResponseError.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    return MessageMcpResponseUnknown.fromJson(map, path);
  }
}

/// An opaque inner MCP result.
final class MessageMcpResponseResult extends MessageMcpResponse {
  const MessageMcpResponseResult({
    this.result,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory MessageMcpResponseResult.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return MessageMcpResponseResult(
      result: AcpJson.readRequired<Object?>(
        map,
        'result',
        (v, _) => v,
        parentPath: path,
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

  static const Set<String> _knownKeys = <String>{'result', '_meta'};

  /// Required, even if JSON null.
  final Object? result;

  /// Optional ACP carrier metadata.
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (result != null) 'result': result!,
    if (meta != null) '_meta': meta!,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageMcpResponseResult &&
          AcpJson.deepEquals(other.result, result) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(result),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'MessageMcpResponseResult(result: $result, meta: $meta)';
}

/// A structured inner MCP error.
final class MessageMcpResponseError extends MessageMcpResponse {
  const MessageMcpResponseError({
    required this.error,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory MessageMcpResponseError.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return MessageMcpResponseError(
      error: AcpJson.readRequired<McpError>(
        map,
        'error',
        McpError.fromJson,
        parentPath: path,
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

  static const Set<String> _knownKeys = <String>{'error', '_meta'};

  /// Required, non-null MCP error object.
  final McpError error;

  /// Optional ACP carrier metadata.
  final Map<String, Object?>? meta;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'error': error.toJson(),
    if (meta != null) '_meta': meta!,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageMcpResponseError &&
          AcpJson.deepEquals(other.error, error) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(error),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'MessageMcpResponseError(error: $error, meta: $meta)';
}

/// Forward-compatible fallback for unrecognized [MessageMcpResponse] values.
final class MessageMcpResponseUnknown extends MessageMcpResponse {
  const MessageMcpResponseUnknown({required this.rawJson});

  factory MessageMcpResponseUnknown.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return MessageMcpResponseUnknown(
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageMcpResponseUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'MessageMcpResponseUnknown($rawJson)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// One model's part of the running total in `cumulativeUsage`.
///
/// See the [Token Usage RFD](https://agentclientprotocol.com/rfds/token-usage).
final class ModelUsage {
  const ModelUsage({
    required this.model,
    required this.usage,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ModelUsage.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ModelUsage _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ModelUsage(
    model: AcpJson.readRequired<String>(
      map,
      'model',
      AcpJson.expectString,
      parentPath: path,
    ),
    usage: AcpJson.readRequired<Usage>(
      map,
      'usage',
      Usage.fromJson,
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

  static const Set<String> _knownKeys = <String>{'model', 'usage', '_meta'};

  /// The model that processed these tokens.
  ///
  /// Agents SHOULD send the identifier used for the calls, such as the provider's model
  /// ID. A display name or an alias is not that identifier.
  final String model;

  /// This model's part of the total.
  final Usage usage;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'model': model,
    'usage': usage.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ModelUsage copyWith({
    String? model,
    Usage? usage,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ModelUsage(
    model: model ?? this.model,
    usage: usage ?? this.usage,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModelUsage &&
          AcpJson.deepEquals(other.model, model) &&
          AcpJson.deepEquals(other.usage, usage) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(model),
    AcpJson.deepHash(usage),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'ModelUsage(model: $model, usage: $usage, meta: $meta)';
}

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

  /// Optional title for the property.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Human-readable description.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// See protocol docs: [Creating a Session](https://agentclientprotocol.com/protocol/v1/draft/session-setup#creating-a-session)
final class NewSessionRequest {
  const NewSessionRequest({
    required this.cwd,
    this.additionalDirectories = const <String>[],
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
    cwd: AcpJson.readRequired<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<String>>(
      map,
      'additionalDirectories',
      AcpJson.expectStringList,
      () => const <String>[],
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
    ),
    mcpServers: AcpJson.readRequired<List<McpServer>>(
      map,
      'mcpServers',
      (v, p) => AcpJson.expectList<McpServer>(v, McpServer.fromJson, path: p),
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: false,
      defaultValue: () => const <McpServer>[],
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

  /// The working directory for this session. Must be an absolute path.
  final String cwd;

  /// Additional workspace roots for this session. Each path MUST be absolute.
  ///
  /// These expand the session's filesystem scope without changing `cwd`, which
  /// remains the base for relative paths. When omitted or empty, no
  /// additional roots are activated for the new session.
  final List<String> additionalDirectories;

  /// List of MCP (Model Context Protocol) servers the agent should connect to.
  final List<McpServer> mcpServers;

  /// System-level instructions for the new session.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent uses its
  /// own default instructions. Clients MUST only send this when the Agent
  /// advertises `sessionCapabilities.systemPrompt`.
  final SystemPrompt? systemPrompt;

  /// Initial values for the new session's configuration options.
  ///
  /// Clients MUST NOT send `configOptions` unless the Agent advertises
  /// `sessionCapabilities.options`. When they include the field, they MUST send an
  /// array. Omit it or send `[]` to use the Agent's defaults for the new session.
  ///
  /// The Agent applies the entries in order, as if the Client had called
  /// `session/set_config_option` once per entry after setup.
  ///
  /// The Agent MUST reject the request with `-32602` (Invalid params) if an entry does not
  /// match the schema or two entries have the same `configId`. It MUST ignore an entry if
  /// the `configId` is unknown, the `type` does not match the option, or the option does
  /// not accept the value at that point.
  ///
  /// The Agent MUST return the values the session actually has in `configOptions` in the
  /// response. It SHOULD NOT send `config_option_update` notifications for these entries.
  /// It SHOULD NOT send other `session/update` notifications caused by these entries
  /// before it responds.
  final List<InitialSessionConfigOption> configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    String? cwd,
    List<String>? additionalDirectories,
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
/// See protocol docs: [Creating a Session](https://agentclientprotocol.com/protocol/v1/draft/session-setup#creating-a-session)
final class NewSessionResponse {
  const NewSessionResponse({
    required this.sessionId,
    this.modes,
    this.configOptions,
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
    modes: AcpJson.readOptional<SessionModeState>(
      map,
      'modes',
      SessionModeState.fromJson,
      parentPath: path,
      defaultOnError: true,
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
    'modes',
    'configOptions',
    '_meta',
  };

  /// Unique identifier for the created session.
  ///
  /// Used in all subsequent requests for this conversation.
  final SessionId sessionId;

  /// Initial mode state if supported by the Agent
  ///
  /// See protocol docs: [Session Modes](https://agentclientprotocol.com/protocol/v1/draft/session-modes)
  final SessionModeState? modes;

  /// Initial session configuration options if supported by the Agent.
  final List<SessionConfigOption>? configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (modes != null) 'modes': modes!.toJson(),
    if (configOptions != null)
      'configOptions': configOptions!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  NewSessionResponse copyWith({
    SessionId? sessionId,
    Object? modes = acpUnset,
    Object? configOptions = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => NewSessionResponse(
    sessionId: sessionId ?? this.sessionId,
    modes: identical(modes, acpUnset) ? this.modes : modes as SessionModeState?,
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as List<SessionConfigOption>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NewSessionResponse &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.modes, modes) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(modes),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'NewSessionResponse(sessionId: $sessionId, modes: $modes, configOptions: $configOptions, meta: $meta)';
}

/// Fire-and-forget information for the user.
///
/// Notices are live events rather than session history. Agents must not rely on
/// a notice being received, displayed, or seen by the user.
/// Agents MUST only send notices when the Client advertised
/// the `session.notices` Client capability. Otherwise, Agents may use an agent
/// message when the information should still be surfaced to the user.
///
/// See RFD: [Session Notices](https://agentclientprotocol.com/rfds/session-notices)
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

  /// Metadata scoped to this notice.
  ///
  /// Omitted and `null` are equivalent and mean no metadata was supplied.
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

/// Client support for presenting live notices to the user.
typedef NoticeCapabilities = Map<String, Object?>;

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

  /// Optional title for the property.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Human-readable description.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  /// Unique identifier for this permission option.
  final PermissionOptionId optionId;

  /// Human-readable label to display to the user.
  final String name;

  /// Hint about the nature of this permission option.
  final PermissionOptionKind kind;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// Helps clients choose appropriate icons and UI treatment.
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

/// A checklist sent with the `plan` session update.
///
/// See protocol docs: [Agent Plan](https://agentclientprotocol.com/protocol/v1/draft/agent-plan)
final class Plan {
  const Plan({
    required this.entries,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Plan.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Plan _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Plan(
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

  static const Set<String> _knownKeys = <String>{'entries', '_meta'};

  /// The list of tasks to be accomplished.
  ///
  /// The Agent MUST send all entries with their current status.
  /// The Client MUST replace the entire checklist with each update.
  final List<PlanEntry> entries;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'entries': entries.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  Plan copyWith({
    List<PlanEntry>? entries,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Plan(
    entries: entries ?? this.entries,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Plan &&
          AcpJson.deepEquals(other.entries, entries) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(entries),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'Plan(entries: $entries, meta: $meta)';
}

/// Capabilities for receiving `plan_update` and `plan_removed` session updates.
final class PlanCapabilities {
  const PlanCapabilities({this.meta, this.extra = const <String, Object?>{}});

  factory PlanCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PlanCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PlanCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  PlanCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PlanCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'PlanCapabilities(meta: $meta)';
}

/// A single entry in the execution plan.
///
/// Represents a task or goal that the assistant intends to accomplish
/// as part of fulfilling the user's request.
/// See protocol docs: [Plan Entries](https://agentclientprotocol.com/protocol/v1/draft/agent-plan#plan-entries)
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
  final String content;

  /// The relative importance of this task.
  /// Used to indicate which tasks are most critical to the overall goal.
  final PlanEntryPriority priority;

  /// Current execution status of this task.
  final PlanEntryStatus status;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// See protocol docs: [Plan Entries](https://agentclientprotocol.com/protocol/v1/draft/agent-plan#plan-entries)
extension type const PlanEntryPriority(String value) {
  factory PlanEntryPriority.fromJson(Object? json, [String path = r'$']) =>
      PlanEntryPriority(AcpJson.expectString(json, path));

  /// High priority task - critical to the overall goal.
  static const PlanEntryPriority high = PlanEntryPriority('high');

  /// Medium priority task - important but not critical.
  static const PlanEntryPriority medium = PlanEntryPriority('medium');

  /// Low priority task - nice to have but not essential.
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
/// See protocol docs: [Plan Entries](https://agentclientprotocol.com/protocol/v1/draft/agent-plan#plan-entries)
extension type const PlanEntryStatus(String value) {
  factory PlanEntryStatus.fromJson(Object? json, [String path = r'$']) =>
      PlanEntryStatus(AcpJson.expectString(json, path));

  /// The task has not started yet.
  static const PlanEntryStatus pending = PlanEntryStatus('pending');

  /// The task is currently being worked on.
  static const PlanEntryStatus inProgress = PlanEntryStatus('in_progress');

  /// The task has been successfully completed.
  static const PlanEntryStatus completed = PlanEntryStatus('completed');

  /// All specification-defined values for [PlanEntryStatus].
  static const List<PlanEntryStatus> values = <PlanEntryStatus>[
    pending,
    inProgress,
    completed,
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    path: AcpJson.readOptional<String>(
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
  final String? path;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    path: identical(path, acpUnset) ? this.path : path as String?,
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Prompt capabilities supported by the agent in `session/prompt` requests.
///
/// Baseline agent functionality requires support for `text`
/// and `resource_link` content blocks in prompt requests.
///
/// Other variants must be explicitly opted in to.
/// Capabilities for different types of content in prompt requests.
///
/// Indicates which content types beyond the baseline (text and resource links)
/// the agent can process.
///
/// See protocol docs: [Prompt Capabilities](https://agentclientprotocol.com/protocol/v1/draft/initialization#prompt-capabilities)
final class PromptCapabilities {
  const PromptCapabilities({
    this.image = false,
    this.audio = false,
    this.embeddedContext = false,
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
    image: AcpJson.readWithDefault<bool>(
      map,
      'image',
      AcpJson.expectBool,
      () => false,
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    audio: AcpJson.readWithDefault<bool>(
      map,
      'audio',
      AcpJson.expectBool,
      () => false,
      parentPath: path,
      defaultOnNull: true,
      defaultOnError: true,
    ),
    embeddedContext: AcpJson.readWithDefault<bool>(
      map,
      'embeddedContext',
      AcpJson.expectBool,
      () => false,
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
    'image',
    'audio',
    'embeddedContext',
    '_meta',
  };

  /// Agent supports `image` content blocks.
  final bool image;

  /// Agent supports `audio` content blocks.
  final bool audio;

  /// Agent supports embedded context in `session/prompt` requests.
  ///
  /// When enabled, the Client is allowed to include `resource` content blocks
  /// in prompt requests for pieces of context that are referenced in the message.
  final bool embeddedContext;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'image': image,
    'audio': audio,
    'embeddedContext': embeddedContext,
    if (meta != null) '_meta': meta!,
  };

  PromptCapabilities copyWith({
    bool? image,
    bool? audio,
    bool? embeddedContext,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptCapabilities(
    image: image ?? this.image,
    audio: audio ?? this.audio,
    embeddedContext: embeddedContext ?? this.embeddedContext,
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

/// Request parameters for sending a user prompt to the agent.
///
/// Contains the user's message and any additional context.
///
/// See protocol docs: [User Message](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#1-user-message)
final class PromptRequest {
  const PromptRequest({
    required this.sessionId,
    required this.prompt,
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
  /// The client MAY include referenced pieces of context as either
  /// `resource` or `resource_link` content blocks.
  ///
  /// When available, `resource` is preferred
  /// as it avoids extra round-trips and allows the message to include
  /// pieces of context from sources the agent may not have access to.
  final List<ContentBlock> prompt;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'prompt': prompt.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  PromptRequest copyWith({
    SessionId? sessionId,
    List<ContentBlock>? prompt,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptRequest(
    sessionId: sessionId ?? this.sessionId,
    prompt: prompt ?? this.prompt,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.prompt, prompt) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(prompt),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'PromptRequest(sessionId: $sessionId, prompt: $prompt, meta: $meta)';
}

/// Response from processing a user prompt.
///
/// See protocol docs: [Check for Completion](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#4-check-for-completion)
final class PromptResponse {
  const PromptResponse({
    required this.stopReason,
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
    stopReason: AcpJson.readRequired<StopReason>(
      map,
      'stopReason',
      StopReason.fromJson,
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

  static const Set<String> _knownKeys = <String>{'stopReason', '_meta'};

  /// Indicates why the agent stopped processing the turn.
  final StopReason stopReason;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'stopReason': stopReason.toJson(),
    if (meta != null) '_meta': meta!,
  };

  PromptResponse copyWith({
    StopReason? stopReason,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptResponse(
    stopReason: stopReason ?? this.stopReason,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptResponse &&
          AcpJson.deepEquals(other.stopReason, stopReason) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(stopReason),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'PromptResponse(stopReason: $stopReason, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// A prompt the Agent predicts the user will send next.
final class PromptSuggestion {
  const PromptSuggestion({
    required this.prompt,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptSuggestion.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static PromptSuggestion _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptSuggestion(
    prompt: AcpJson.readRequired<List<ContentBlock>>(
      map,
      'prompt',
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

  static const Set<String> _knownKeys = <String>{'prompt', '_meta'};

  /// The content of the suggested prompt.
  ///
  /// Required and non-null. Must contain at least one content block. This is
  /// the same type as the `prompt` field of `session/prompt`, and the Client
  /// can send it in that field unchanged.
  ///
  /// Agents MUST only use `text` and `resource_link` content blocks, and
  /// other content block types that both the Agent's prompt capabilities
  /// and the Client's `session.promptSuggestions` capability advertise.
  /// Agents MUST NOT send a prompt whose only content is empty or
  /// whitespace-only text.
  final List<ContentBlock> prompt;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'prompt': prompt.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  PromptSuggestion copyWith({
    List<ContentBlock>? prompt,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptSuggestion(
    prompt: prompt ?? this.prompt,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptSuggestion &&
          AcpJson.deepEquals(other.prompt, prompt) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(prompt),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'PromptSuggestion(prompt: $prompt, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Capabilities for audio content in prompt suggestions.
///
/// Supplying `{}` means the client can offer suggestions that include audio.
final class PromptSuggestionsAudioCapabilities {
  const PromptSuggestionsAudioCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptSuggestionsAudioCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static PromptSuggestionsAudioCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptSuggestionsAudioCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  PromptSuggestionsAudioCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptSuggestionsAudioCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptSuggestionsAudioCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'PromptSuggestionsAudioCapabilities(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Client support for `prompt_suggestions_update` session updates.
///
/// Supplying `{}` means the client can offer prompt suggestions made of `text`
/// and `resource_link` content blocks. The client opts in to other content
/// block types with the fields below. They have the same names as the agent's
/// prompt capabilities.
final class PromptSuggestionsCapabilities {
  const PromptSuggestionsCapabilities({
    this.image,
    this.audio,
    this.embeddedContext,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptSuggestionsCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static PromptSuggestionsCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptSuggestionsCapabilities(
    image: AcpJson.readOptional<PromptSuggestionsImageCapabilities>(
      map,
      'image',
      PromptSuggestionsImageCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    audio: AcpJson.readOptional<PromptSuggestionsAudioCapabilities>(
      map,
      'audio',
      PromptSuggestionsAudioCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    embeddedContext:
        AcpJson.readOptional<PromptSuggestionsEmbeddedContextCapabilities>(
          map,
          'embeddedContext',
          PromptSuggestionsEmbeddedContextCapabilities.fromJson,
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

  /// Whether prompt suggestions may include `image` content blocks.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise support.
  /// Supplying `{}` means the client can offer suggestions that include images.
  final PromptSuggestionsImageCapabilities? image;

  /// Whether prompt suggestions may include `audio` content blocks.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise support.
  /// Supplying `{}` means the client can offer suggestions that include audio.
  final PromptSuggestionsAudioCapabilities? audio;

  /// Whether prompt suggestions may include `resource` content blocks.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise support.
  /// Supplying `{}` means the client can offer suggestions that include
  /// embedded resources.
  final PromptSuggestionsEmbeddedContextCapabilities? embeddedContext;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

  PromptSuggestionsCapabilities copyWith({
    Object? image = acpUnset,
    Object? audio = acpUnset,
    Object? embeddedContext = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptSuggestionsCapabilities(
    image: identical(image, acpUnset)
        ? this.image
        : image as PromptSuggestionsImageCapabilities?,
    audio: identical(audio, acpUnset)
        ? this.audio
        : audio as PromptSuggestionsAudioCapabilities?,
    embeddedContext: identical(embeddedContext, acpUnset)
        ? this.embeddedContext
        : embeddedContext as PromptSuggestionsEmbeddedContextCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptSuggestionsCapabilities &&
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
      'PromptSuggestionsCapabilities(image: $image, audio: $audio, embeddedContext: $embeddedContext, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Capabilities for embedded resources in prompt suggestions.
///
/// Supplying `{}` means the client can offer suggestions that include
/// `resource` content blocks.
final class PromptSuggestionsEmbeddedContextCapabilities {
  const PromptSuggestionsEmbeddedContextCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptSuggestionsEmbeddedContextCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static PromptSuggestionsEmbeddedContextCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptSuggestionsEmbeddedContextCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  PromptSuggestionsEmbeddedContextCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptSuggestionsEmbeddedContextCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptSuggestionsEmbeddedContextCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'PromptSuggestionsEmbeddedContextCapabilities(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Capabilities for image content in prompt suggestions.
///
/// Supplying `{}` means the client can offer suggestions that include images.
final class PromptSuggestionsImageCapabilities {
  const PromptSuggestionsImageCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptSuggestionsImageCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static PromptSuggestionsImageCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptSuggestionsImageCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  PromptSuggestionsImageCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptSuggestionsImageCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptSuggestionsImageCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'PromptSuggestionsImageCapabilities(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Replaces the session's current list of prompt suggestions.
///
/// A prompt suggestion is a prompt the Agent predicts the user will send next.
/// The Client offers suggestions where the user writes the next prompt. The
/// list in the most recent update is the current list until the Agent sends
/// another update. A session starts with an empty list.
///
/// Suggestions are not part of session history. Agents SHOULD NOT include
/// this update when they replay a session.
///
/// Agents MUST only send this update when the Client advertised
/// the `session.promptSuggestions` Client capability.
final class PromptSuggestionsUpdate {
  const PromptSuggestionsUpdate({
    required this.suggestions,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory PromptSuggestionsUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static PromptSuggestionsUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => PromptSuggestionsUpdate(
    suggestions: AcpJson.readRequired<List<PromptSuggestion>>(
      map,
      'suggestions',
      (v, p) => AcpJson.expectList<PromptSuggestion>(
        v,
        PromptSuggestion.fromJson,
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

  static const Set<String> _knownKeys = <String>{'suggestions', '_meta'};

  /// The suggestions the Client can offer, ordered most likely first.
  ///
  /// Required and non-null. An empty list withdraws the suggestions the
  /// Client is offering.
  final List<PromptSuggestion> suggestions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'suggestions': suggestions.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  PromptSuggestionsUpdate copyWith({
    List<PromptSuggestion>? suggestions,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => PromptSuggestionsUpdate(
    suggestions: suggestions ?? this.suggestions,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PromptSuggestionsUpdate &&
          AcpJson.deepEquals(other.suggestions, suggestions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(suggestions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'PromptSuggestionsUpdate(suggestions: $suggestions, meta: $meta)';
}

/// Protocol version identifier.
///
/// This version is only bumped for breaking changes.
/// Non-breaking changes should be introduced via capabilities.
typedef ProtocolVersion = int;

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Current effective non-secret routing configuration for a provider.
final class ProviderCurrentConfig {
  const ProviderCurrentConfig({
    required this.apiType,
    required this.baseUrl,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ProviderCurrentConfig.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ProviderCurrentConfig _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ProviderCurrentConfig(
    apiType: AcpJson.readRequired<LlmProtocol>(
      map,
      'apiType',
      LlmProtocol.fromJson,
      parentPath: path,
    ),
    baseUrl: AcpJson.readRequired<String>(
      map,
      'baseUrl',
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

  static const Set<String> _knownKeys = <String>{'apiType', 'baseUrl', '_meta'};

  /// Protocol currently used by this provider.
  final LlmProtocol apiType;

  /// Base URL currently used by this provider.
  final String baseUrl;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'apiType': apiType.toJson(),
    'baseUrl': baseUrl,
    if (meta != null) '_meta': meta!,
  };

  ProviderCurrentConfig copyWith({
    LlmProtocol? apiType,
    String? baseUrl,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ProviderCurrentConfig(
    apiType: apiType ?? this.apiType,
    baseUrl: baseUrl ?? this.baseUrl,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProviderCurrentConfig &&
          AcpJson.deepEquals(other.apiType, apiType) &&
          AcpJson.deepEquals(other.baseUrl, baseUrl) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(apiType),
    AcpJson.deepHash(baseUrl),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ProviderCurrentConfig(apiType: $apiType, baseUrl: $baseUrl, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Unique identifier for a configurable LLM provider.
typedef ProviderId = String;

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Information about a configurable LLM provider.
final class ProviderInfo {
  const ProviderInfo({
    required this.providerId,
    required this.supported,
    required this.requiredField,
    this.current,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ProviderInfo.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ProviderInfo _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ProviderInfo(
    providerId: AcpJson.readRequired<ProviderId>(
      map,
      'providerId',
      AcpJson.expectString,
      parentPath: path,
    ),
    supported: AcpJson.readRequired<List<LlmProtocol>>(
      map,
      'supported',
      (v, p) => AcpJson.expectList<LlmProtocol>(
        v,
        LlmProtocol.fromJson,
        path: p,
        skipInvalidItems: true,
      ),
      parentPath: path,
    ),
    requiredField: AcpJson.readRequired<bool>(
      map,
      'required',
      AcpJson.expectBool,
      parentPath: path,
    ),
    current: AcpJson.readOptional<ProviderCurrentConfig>(
      map,
      'current',
      ProviderCurrentConfig.fromJson,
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
    'providerId',
    'supported',
    'required',
    'current',
    '_meta',
  };

  /// Provider identifier, for example "main" or "openai".
  final ProviderId providerId;

  /// Supported protocol types for this provider.
  final List<LlmProtocol> supported;

  /// Whether this provider is mandatory and cannot be disabled via `providers/disable`.
  /// If true, clients MUST NOT call `providers/disable` for this provider ID.
  final bool requiredField;

  /// Current effective non-secret routing config.
  /// Null or omitted means provider is disabled.
  final ProviderCurrentConfig? current;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'providerId': providerId,
    'supported': supported.map<Object?>((item) => item.toJson()).toList(),
    'required': requiredField,
    if (current != null) 'current': current!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  ProviderInfo copyWith({
    ProviderId? providerId,
    List<LlmProtocol>? supported,
    bool? requiredField,
    Object? current = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ProviderInfo(
    providerId: providerId ?? this.providerId,
    supported: supported ?? this.supported,
    requiredField: requiredField ?? this.requiredField,
    current: identical(current, acpUnset)
        ? this.current
        : current as ProviderCurrentConfig?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProviderInfo &&
          AcpJson.deepEquals(other.providerId, providerId) &&
          AcpJson.deepEquals(other.supported, supported) &&
          AcpJson.deepEquals(other.requiredField, requiredField) &&
          AcpJson.deepEquals(other.current, current) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(providerId),
    AcpJson.deepHash(supported),
    AcpJson.deepHash(requiredField),
    AcpJson.deepHash(current),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ProviderInfo(providerId: $providerId, supported: $supported, requiredField: $requiredField, current: $current, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Provider configuration capabilities supported by the agent.
///
/// Supplying `{}` means the agent supports provider configuration methods.
final class ProvidersCapabilities {
  const ProvidersCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ProvidersCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ProvidersCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ProvidersCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ProvidersCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ProvidersCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProvidersCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ProvidersCapabilities(meta: $meta)';
}

/// A JSON-RPC notification object.
final class ProxyNotification {
  const ProxyNotification({
    required this.method,
    this.params,
    this.extra = const <String, Object?>{},
  });

  factory ProxyNotification.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ProxyNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ProxyNotification(
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: AcpJson.readOptional<ProxySuccessorNotification>(
      map,
      'params',
      ProxySuccessorNotification.fromJson,
      parentPath: path,
      defaultOnError: false,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'method', 'params'};

  /// The notification method name.
  final String method;

  /// Method-specific notification parameters.
  final ProxySuccessorNotification? params;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'method': method,
    if (params != null) 'params': params!.toJson(),
  };

  ProxyNotification copyWith({
    String? method,
    Object? params = acpUnset,
    Map<String, Object?>? extra,
  }) => ProxyNotification(
    method: method ?? this.method,
    params: identical(params, acpUnset)
        ? this.params
        : params as ProxySuccessorNotification?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProxyNotification &&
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
  String toString() => 'ProxyNotification(method: $method, params: $params)';
}

/// A JSON-RPC request object.
final class ProxyRequest {
  const ProxyRequest({
    required this.id,
    required this.method,
    this.params,
    this.extra = const <String, Object?>{},
  });

  factory ProxyRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ProxyRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ProxyRequest(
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

  ProxyRequest copyWith({
    RequestId? id,
    String? method,
    Object? params = acpUnset,
    Map<String, Object?>? extra,
  }) => ProxyRequest(
    id: id ?? this.id,
    method: method ?? this.method,
    params: identical(params, acpUnset) ? this.params : params as Object?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProxyRequest &&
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
      'ProxyRequest(id: $id, method: $method, params: $params)';
}

/// A JSON-RPC response object.
sealed class ProxyResponse {
  const ProxyResponse();

  Map<String, Object?> toJson();

  factory ProxyResponse.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    if (map.containsKey('id') && map.containsKey('result')) {
      try {
        return ProxyResponseResult.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    if (map.containsKey('id') && map.containsKey('error')) {
      try {
        return ProxyResponseError.fromJson(map, path);
      } on AcpFormatException {
        // Try next variant.
      }
    }
    return ProxyResponseUnknown.fromJson(map, path);
  }
}

/// A successful JSON-RPC response.
final class ProxyResponseResult extends ProxyResponse {
  const ProxyResponseResult({
    required this.id,
    this.result,
    this.extra = const <String, Object?>{},
  });

  factory ProxyResponseResult.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ProxyResponseResult(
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
      (other is ProxyResponseResult &&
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
  String toString() => 'ProxyResponseResult(id: $id, result: $result)';
}

/// A failed JSON-RPC response.
final class ProxyResponseError extends ProxyResponse {
  const ProxyResponseError({
    required this.id,
    required this.error,
    this.extra = const <String, Object?>{},
  });

  factory ProxyResponseError.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ProxyResponseError(
      id: AcpJson.readRequired<RequestId>(
        map,
        'id',
        RequestId.fromJson,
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
  final RequestId id;

  /// Method-specific error data.
  final Error error;
  final Map<String, Object?> extra;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id.toJson(),
    'error': error.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProxyResponseError &&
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
  String toString() => 'ProxyResponseError(id: $id, error: $error)';
}

/// Forward-compatible fallback for unrecognized [ProxyResponse] values.
final class ProxyResponseUnknown extends ProxyResponse {
  const ProxyResponseUnknown({required this.rawJson});

  factory ProxyResponseUnknown.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return ProxyResponseUnknown(
      rawJson: Map<String, Object?>.unmodifiable(map),
    );
  }

  final Map<String, Object?> rawJson;

  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProxyResponseUnknown &&
          AcpJson.deepEquals(other.rawJson, rawJson));

  @override
  int get hashCode => AcpJson.deepHash(rawJson);

  @override
  String toString() => 'ProxyResponseUnknown($rawJson)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Parameters of a `proxy/successor` notification.
///
/// A proxy sends it to forward a message to its successor, and the conductor sends it to
/// deliver a message from the successor to the proxy. The envelope wraps one notification: `method`
/// and `params` are the wrapped notification's method and params.
///
/// See the [Proxy Chains RFD](https://agentclientprotocol.com/rfds/proxy-chains).
final class ProxySuccessorNotification {
  const ProxySuccessorNotification({
    required this.method,
    this.params,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ProxySuccessorNotification.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ProxySuccessorNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ProxySuccessorNotification(
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: map['params'],
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'method', 'params', '_meta'};

  /// Method name of the wrapped notification.
  final String method;

  /// Params of the wrapped notification, forwarded unchanged.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the wrapped notification has no params.
  /// When present, it MUST be a JSON object or array, as JSON-RPC requires.
  /// The wrapped notification's own `_meta` stays inside these params.
  final Object? params;

  /// Metadata for the `proxy/successor` envelope itself, separate from the wrapped
  /// message's `_meta`. It is hop-local: the conductor does not copy it into the message
  /// it unwraps.
  ///
  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'method': method,
    if (params != null) 'params': params!,
    if (meta != null) '_meta': meta!,
  };

  ProxySuccessorNotification copyWith({
    String? method,
    Object? params = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ProxySuccessorNotification(
    method: method ?? this.method,
    params: identical(params, acpUnset) ? this.params : params as Object?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProxySuccessorNotification &&
          AcpJson.deepEquals(other.method, method) &&
          AcpJson.deepEquals(other.params, params) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(method),
    AcpJson.deepHash(params),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ProxySuccessorNotification(method: $method, params: $params, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Parameters of a `proxy/successor` request.
///
/// A proxy sends it to forward a message to its successor, and the conductor sends it to
/// deliver a message from the successor to the proxy. The envelope wraps one request: `method`
/// and `params` are the wrapped request's method and params.
///
/// The result or error of the wrapped request is returned unchanged, as the same JSON value,
/// as the result or error of the `proxy/successor` request. Errors the conductor returns
/// itself, for example because the successor has exited, are not wrapped results.
///
/// To cancel it, the sender sends `$/cancel_request` with the ID of this `proxy/successor`
/// request on the same connection. Cancellation is never forwarded to another hop.
///
/// See the [Proxy Chains RFD](https://agentclientprotocol.com/rfds/proxy-chains).
final class ProxySuccessorRequest {
  const ProxySuccessorRequest({
    required this.method,
    this.params,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ProxySuccessorRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ProxySuccessorRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ProxySuccessorRequest(
    method: AcpJson.readRequired<String>(
      map,
      'method',
      AcpJson.expectString,
      parentPath: path,
    ),
    params: map['params'],
    meta: AcpJson.readOptional<Map<String, Object?>>(
      map,
      '_meta',
      AcpJson.expectMap,
      parentPath: path,
      defaultOnError: true,
    ),
    extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),
  );

  static const Set<String> _knownKeys = <String>{'method', 'params', '_meta'};

  /// Method name of the wrapped request.
  final String method;

  /// Params of the wrapped request, forwarded unchanged.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the wrapped request has no params.
  /// When present, it MUST be a JSON object or array, as JSON-RPC requires.
  /// The wrapped request's own `_meta` stays inside these params.
  final Object? params;

  /// Metadata for the `proxy/successor` envelope itself, separate from the wrapped
  /// message's `_meta`. It is hop-local: the conductor does not copy it into the message
  /// it unwraps.
  ///
  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'method': method,
    if (params != null) 'params': params!,
    if (meta != null) '_meta': meta!,
  };

  ProxySuccessorRequest copyWith({
    String? method,
    Object? params = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ProxySuccessorRequest(
    method: method ?? this.method,
    params: identical(params, acpUnset) ? this.params : params as Object?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProxySuccessorRequest &&
          AcpJson.deepEquals(other.method, method) &&
          AcpJson.deepEquals(other.params, params) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(method),
    AcpJson.deepHash(params),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ProxySuccessorRequest(method: $method, params: $params, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Result of a `proxy/successor` request: the wrapped request's result, forwarded unchanged.
typedef ProxySuccessorResponse = Object?;

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Quota capabilities supported by the Agent.
///
/// Supplying `{}` means the Agent supports the `quota/status` method and can send
/// `quota/status_update` notifications.
final class QuotaCapabilities {
  const QuotaCapabilities({this.meta, this.extra = const <String, Object?>{}});

  factory QuotaCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static QuotaCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => QuotaCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  QuotaCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => QuotaCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuotaCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'QuotaCapabilities(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// One measurement of a quota pool, such as a 5-hour window, a weekly window, a balance,
/// or a spend cap.
///
/// Every value is optional. Agents report what their provider reports, and MUST NOT make
/// up a value that the provider did not report.
final class QuotaMeter {
  const QuotaMeter({
    required this.meterId,
    this.label,
    this.usedPercent,
    this.used,
    this.limit,
    this.remaining,
    this.unit,
    this.window,
    this.resetsAt,
    this.status,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory QuotaMeter.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static QuotaMeter _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => QuotaMeter(
    meterId: AcpJson.readRequired<QuotaMeterId>(
      map,
      'meterId',
      AcpJson.expectString,
      parentPath: path,
    ),
    label: AcpJson.readOptional<String>(
      map,
      'label',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    usedPercent: AcpJson.readOptional<double>(
      map,
      'usedPercent',
      AcpJson.expectDouble,
      parentPath: path,
      defaultOnError: true,
    ),
    used: AcpJson.readOptional<double>(
      map,
      'used',
      AcpJson.expectDouble,
      parentPath: path,
      defaultOnError: true,
    ),
    limit: AcpJson.readOptional<double>(
      map,
      'limit',
      AcpJson.expectDouble,
      parentPath: path,
      defaultOnError: true,
    ),
    remaining: AcpJson.readOptional<double>(
      map,
      'remaining',
      AcpJson.expectDouble,
      parentPath: path,
      defaultOnError: true,
    ),
    unit: AcpJson.readOptional<String>(
      map,
      'unit',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    window: AcpJson.readOptional<String>(
      map,
      'window',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    resetsAt: AcpJson.readOptional<String>(
      map,
      'resetsAt',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    status: AcpJson.readOptional<QuotaMeterStatus>(
      map,
      'status',
      QuotaMeterStatus.fromJson,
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
    'meterId',
    'label',
    'usedPercent',
    'used',
    'limit',
    'remaining',
    'unit',
    'window',
    'resetsAt',
    'status',
    '_meta',
  };

  /// Identifies the meter. Unique within its pool.
  ///
  /// The Agent chooses the value and keeps it stable, as it does for the pool
  /// identifier. Clients do not interpret it.
  final QuotaMeterId meterId;

  /// Human-readable name for the meter, suitable for display on its own as plain text,
  /// for example `5-hour limit`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no label is reported.
  final String? label;

  /// Percentage of the limit that is used, from 0 to 100. The value can be above 100
  /// when the provider reports usage over the limit.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no percentage is reported.
  final double? usedPercent;

  /// Amount used in the current window or period, in `unit`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no used amount is reported.
  final double? used;

  /// Size of the limit, in `unit`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no limit is reported.
  /// Neither means that the meter is unlimited.
  final double? limit;

  /// Amount left, in `unit`, for example a balance.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no remaining amount is reported.
  final double? remaining;

  /// Unit of `used`, `limit`, and `remaining`: an ISO 4217 currency code (three uppercase
  /// letters, such as `USD`), or another unit in lowercase, such as `requests`, `tokens`,
  /// or `credits`. A currency amount is in the currency's main unit, for example `12.5`
  /// with `USD`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the provider did not report a
  /// unit. Agents MUST NOT guess a unit that the provider did not report.
  final String? unit;

  /// Length of the window or period as an ISO 8601 duration, such as `PT5H`, `P7D`, or
  /// `P1M`. Agents SHOULD send it whenever the provider reports the length.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no length is reported.
  final String? window;

  /// RFC 3339 timestamp of when the window or period resets.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no reset time is reported.
  final String? resetsAt;

  /// How close the meter is to its limit, as judged by the Agent or its provider.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no status is reported.
  final QuotaMeterStatus? status;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'meterId': meterId,
    if (label != null) 'label': label!,
    if (usedPercent != null) 'usedPercent': usedPercent!,
    if (used != null) 'used': used!,
    if (limit != null) 'limit': limit!,
    if (remaining != null) 'remaining': remaining!,
    if (unit != null) 'unit': unit!,
    if (window != null) 'window': window!,
    if (resetsAt != null) 'resetsAt': resetsAt!,
    if (status != null) 'status': status!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  QuotaMeter copyWith({
    QuotaMeterId? meterId,
    Object? label = acpUnset,
    Object? usedPercent = acpUnset,
    Object? used = acpUnset,
    Object? limit = acpUnset,
    Object? remaining = acpUnset,
    Object? unit = acpUnset,
    Object? window = acpUnset,
    Object? resetsAt = acpUnset,
    Object? status = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => QuotaMeter(
    meterId: meterId ?? this.meterId,
    label: identical(label, acpUnset) ? this.label : label as String?,
    usedPercent: identical(usedPercent, acpUnset)
        ? this.usedPercent
        : usedPercent as double?,
    used: identical(used, acpUnset) ? this.used : used as double?,
    limit: identical(limit, acpUnset) ? this.limit : limit as double?,
    remaining: identical(remaining, acpUnset)
        ? this.remaining
        : remaining as double?,
    unit: identical(unit, acpUnset) ? this.unit : unit as String?,
    window: identical(window, acpUnset) ? this.window : window as String?,
    resetsAt: identical(resetsAt, acpUnset)
        ? this.resetsAt
        : resetsAt as String?,
    status: identical(status, acpUnset)
        ? this.status
        : status as QuotaMeterStatus?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuotaMeter &&
          AcpJson.deepEquals(other.meterId, meterId) &&
          AcpJson.deepEquals(other.label, label) &&
          AcpJson.deepEquals(other.usedPercent, usedPercent) &&
          AcpJson.deepEquals(other.used, used) &&
          AcpJson.deepEquals(other.limit, limit) &&
          AcpJson.deepEquals(other.remaining, remaining) &&
          AcpJson.deepEquals(other.unit, unit) &&
          AcpJson.deepEquals(other.window, window) &&
          AcpJson.deepEquals(other.resetsAt, resetsAt) &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(meterId),
    AcpJson.deepHash(label),
    AcpJson.deepHash(usedPercent),
    AcpJson.deepHash(used),
    AcpJson.deepHash(limit),
    AcpJson.deepHash(remaining),
    AcpJson.deepHash(unit),
    AcpJson.deepHash(window),
    AcpJson.deepHash(resetsAt),
    AcpJson.deepHash(status),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'QuotaMeter(meterId: $meterId, label: $label, usedPercent: $usedPercent, used: $used, limit: $limit, remaining: $remaining, unit: $unit, window: $window, resetsAt: $resetsAt, status: $status, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Typed identifier of a quota meter. It is unique within its pool.
typedef QuotaMeterId = String;

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// How close a quota meter is to its limit.
extension type const QuotaMeterStatus(String value) {
  factory QuotaMeterStatus.fromJson(Object? json, [String path = r'$']) =>
      QuotaMeterStatus(AcpJson.expectString(json, path));

  /// Within the limit.
  static const QuotaMeterStatus ok = QuotaMeterStatus('ok');

  /// Close to the limit.
  static const QuotaMeterStatus warning = QuotaMeterStatus('warning');

  /// The limit has been reached.
  static const QuotaMeterStatus exceeded = QuotaMeterStatus('exceeded');

  /// All specification-defined values for [QuotaMeterStatus].
  static const List<QuotaMeterStatus> values = <QuotaMeterStatus>[
    ok,
    warning,
    exceeded,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// An allowance that usage counts against, such as a plan allowance, a per-model
/// allowance, a credit balance, or a budget for extra usage.
final class QuotaPool {
  const QuotaPool({
    required this.poolId,
    this.label,
    this.description,
    this.url,
    this.state,
    required this.meters,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory QuotaPool.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static QuotaPool _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => QuotaPool(
    poolId: AcpJson.readRequired<QuotaPoolId>(
      map,
      'poolId',
      AcpJson.expectString,
      parentPath: path,
    ),
    label: AcpJson.readOptional<String>(
      map,
      'label',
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
    url: AcpJson.readOptional<String>(
      map,
      'url',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    state: AcpJson.readOptional<QuotaPoolState>(
      map,
      'state',
      QuotaPoolState.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    meters: AcpJson.readRequired<List<QuotaMeter>>(
      map,
      'meters',
      (v, p) => AcpJson.expectList<QuotaMeter>(
        v,
        QuotaMeter.fromJson,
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
    'poolId',
    'label',
    'description',
    'url',
    'state',
    'meters',
    '_meta',
  };

  /// Identifies the pool. Unique within the snapshot.
  ///
  /// The Agent chooses the value and SHOULD keep it the same across snapshots and
  /// connections. Clients do not interpret it.
  final QuotaPoolId poolId;

  /// Human-readable name for the pool, suitable for display on its own as plain text,
  /// for example `Plan usage`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no label is reported.
  final String? label;

  /// Short plain-text description shown with the label, for example the reason the pool
  /// is unavailable.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no description is reported.
  final String? description;

  /// Absolute URL of a page where the user can see the pool's usage or manage its limits,
  /// for example the provider's usage settings.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no page is reported.
  final String? url;

  /// Whether the pool can be used now.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent does not know.
  /// Clients MUST treat values they do not recognize as `unavailable`.
  final QuotaPoolState? state;

  /// The measurements of this pool, in display order.
  ///
  /// Required. The list can be empty, for example for a pool that is not enabled.
  final List<QuotaMeter> meters;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'poolId': poolId,
    if (label != null) 'label': label!,
    if (description != null) 'description': description!,
    if (url != null) 'url': url!,
    if (state != null) 'state': state!.toJson(),
    'meters': meters.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  QuotaPool copyWith({
    QuotaPoolId? poolId,
    Object? label = acpUnset,
    Object? description = acpUnset,
    Object? url = acpUnset,
    Object? state = acpUnset,
    List<QuotaMeter>? meters,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => QuotaPool(
    poolId: poolId ?? this.poolId,
    label: identical(label, acpUnset) ? this.label : label as String?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    url: identical(url, acpUnset) ? this.url : url as String?,
    state: identical(state, acpUnset) ? this.state : state as QuotaPoolState?,
    meters: meters ?? this.meters,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuotaPool &&
          AcpJson.deepEquals(other.poolId, poolId) &&
          AcpJson.deepEquals(other.label, label) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.url, url) &&
          AcpJson.deepEquals(other.state, state) &&
          AcpJson.deepEquals(other.meters, meters) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(poolId),
    AcpJson.deepHash(label),
    AcpJson.deepHash(description),
    AcpJson.deepHash(url),
    AcpJson.deepHash(state),
    AcpJson.deepHash(meters),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'QuotaPool(poolId: $poolId, label: $label, description: $description, url: $url, state: $state, meters: $meters, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Typed identifier of a quota pool.
typedef QuotaPoolId = String;

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Whether a quota pool can be used.
extension type const QuotaPoolState(String value) {
  factory QuotaPoolState.fromJson(Object? json, [String path = r'$']) =>
      QuotaPoolState(AcpJson.expectString(json, path));

  /// The pool can be used.
  static const QuotaPoolState available = QuotaPoolState('available');

  /// A limit of the pool has been reached, or its balance is used up.
  static const QuotaPoolState exhausted = QuotaPoolState('exhausted');

  /// The pool cannot be used for another reason, such as a setting or a policy.
  static const QuotaPoolState unavailable = QuotaPoolState('unavailable');

  /// All specification-defined values for [QuotaPoolState].
  static const List<QuotaPoolState> values = <QuotaPoolState>[
    available,
    exhausted,
    unavailable,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for the `quota/status` method.
///
/// Asks the Agent for a snapshot of every quota pool it knows about for the accounts it
/// uses. The request names no session, so Clients can send it at any time after
/// `initialize`.
final class QuotaStatusRequest {
  const QuotaStatusRequest({this.meta, this.extra = const <String, Object?>{}});

  factory QuotaStatusRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static QuotaStatusRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => QuotaStatusRequest(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  QuotaStatusRequest copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => QuotaStatusRequest(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuotaStatusRequest &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'QuotaStatusRequest(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Response to the `quota/status` method.
///
/// A snapshot of the quota of the accounts the Agent uses. It replaces the snapshot the
/// Client holds.
final class QuotaStatusResponse {
  const QuotaStatusResponse({
    required this.pools,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory QuotaStatusResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static QuotaStatusResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => QuotaStatusResponse(
    pools: AcpJson.readRequired<List<QuotaPool>>(
      map,
      'pools',
      (v, p) => AcpJson.expectList<QuotaPool>(
        v,
        QuotaPool.fromJson,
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

  static const Set<String> _knownKeys = <String>{'pools', '_meta'};

  /// Every quota pool the Agent knows about, in display order.
  ///
  /// Required. An empty list means the Agent has no quota data for the accounts it uses.
  final List<QuotaPool> pools;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'pools': pools.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  QuotaStatusResponse copyWith({
    List<QuotaPool>? pools,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => QuotaStatusResponse(
    pools: pools ?? this.pools,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuotaStatusResponse &&
          AcpJson.deepEquals(other.pools, pools) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(pools),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'QuotaStatusResponse(pools: $pools, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Notification the Agent sends when its quota data changes.
///
/// Each notification has the same fields as a `quota/status` result. It is a
/// complete snapshot that replaces the quota data the Client holds for the
/// whole connection.
///
/// Agents that advertise `quota` MAY send `quota/status_update` at any time
/// after `initialize`.
///
/// The Agent SHOULD NOT send `quota/status_update` if it would repeat the
/// previous quota snapshot. The previous snapshot is the `quota/status`
/// result or `quota/status_update` notification the Agent sent most recently
/// on the same connection.
final class QuotaStatusUpdateNotification {
  const QuotaStatusUpdateNotification({
    required this.pools,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory QuotaStatusUpdateNotification.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static QuotaStatusUpdateNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => QuotaStatusUpdateNotification(
    pools: AcpJson.readRequired<List<QuotaPool>>(
      map,
      'pools',
      (v, p) => AcpJson.expectList<QuotaPool>(
        v,
        QuotaPool.fromJson,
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

  static const Set<String> _knownKeys = <String>{'pools', '_meta'};

  /// Every quota pool the Agent knows about, in display order.
  ///
  /// Required. An empty list means the Agent has no quota data for the accounts it uses.
  final List<QuotaPool> pools;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'pools': pools.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  QuotaStatusUpdateNotification copyWith({
    List<QuotaPool>? pools,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => QuotaStatusUpdateNotification(
    pools: pools ?? this.pools,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuotaStatusUpdateNotification &&
          AcpJson.deepEquals(other.pools, pools) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(pools),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'QuotaStatusUpdateNotification(pools: $pools, meta: $meta)';
}

/// Request to read content from a text file.
///
/// Only available if the client supports the `fs.readTextFile` capability.
final class ReadTextFileRequest {
  const ReadTextFileRequest({
    required this.sessionId,
    required this.path,
    this.line,
    this.limit,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ReadTextFileRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ReadTextFileRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ReadTextFileRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    path: AcpJson.readRequired<String>(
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
      defaultOnError: false,
    ),
    limit: AcpJson.readOptional<int>(
      map,
      'limit',
      AcpJson.expectInt,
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
    'path',
    'line',
    'limit',
    '_meta',
  };

  /// The session ID for this request.
  final SessionId sessionId;

  /// Absolute path to the file to read.
  final String path;

  /// Line number to start reading from (1-based).
  final int? line;

  /// Maximum number of lines to read.
  final int? limit;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'path': path,
    if (line != null) 'line': line!,
    if (limit != null) 'limit': limit!,
    if (meta != null) '_meta': meta!,
  };

  ReadTextFileRequest copyWith({
    SessionId? sessionId,
    String? path,
    Object? line = acpUnset,
    Object? limit = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ReadTextFileRequest(
    sessionId: sessionId ?? this.sessionId,
    path: path ?? this.path,
    line: identical(line, acpUnset) ? this.line : line as int?,
    limit: identical(limit, acpUnset) ? this.limit : limit as int?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadTextFileRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.path, path) &&
          AcpJson.deepEquals(other.line, line) &&
          AcpJson.deepEquals(other.limit, limit) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(path),
    AcpJson.deepHash(line),
    AcpJson.deepHash(limit),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ReadTextFileRequest(sessionId: $sessionId, path: $path, line: $line, limit: $limit, meta: $meta)';
}

/// Response containing the contents of a text file.
final class ReadTextFileResponse {
  const ReadTextFileResponse({
    required this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ReadTextFileResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ReadTextFileResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ReadTextFileResponse(
    content: AcpJson.readRequired<String>(
      map,
      'content',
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

  static const Set<String> _knownKeys = <String>{'content', '_meta'};

  /// Content payload returned by this response.
  final String content;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'content': content,
    if (meta != null) '_meta': meta!,
  };

  ReadTextFileResponse copyWith({
    String? content,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ReadTextFileResponse(
    content: content ?? this.content,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadTextFileResponse &&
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
  String toString() => 'ReadTextFileResponse(content: $content, meta: $meta)';
}

/// Request to release a terminal and free its resources.
final class ReleaseTerminalRequest {
  const ReleaseTerminalRequest({
    required this.sessionId,
    required this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ReleaseTerminalRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ReleaseTerminalRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ReleaseTerminalRequest(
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

  /// The session ID for this request.
  final SessionId sessionId;

  /// The ID of the terminal to release.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'terminalId': terminalId,
    if (meta != null) '_meta': meta!,
  };

  ReleaseTerminalRequest copyWith({
    SessionId? sessionId,
    TerminalId? terminalId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ReleaseTerminalRequest(
    sessionId: sessionId ?? this.sessionId,
    terminalId: terminalId ?? this.terminalId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReleaseTerminalRequest &&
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
      'ReleaseTerminalRequest(sessionId: $sessionId, terminalId: $terminalId, meta: $meta)';
}

/// Response to terminal/release method
final class ReleaseTerminalResponse {
  const ReleaseTerminalResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ReleaseTerminalResponse.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static ReleaseTerminalResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ReleaseTerminalResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  ReleaseTerminalResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ReleaseTerminalResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReleaseTerminalResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'ReleaseTerminalResponse(meta: $meta)';
}

/// JSON RPC Request Id
///
/// An identifier established by the Client that MUST contain a String, Number, or NULL value if included. If it is not included it is assumed to be a notification. The value SHOULD normally not be Null \[1\] and Numbers SHOULD NOT contain fractional parts \[2\]
///
/// The Server MUST reply with the same value in the Response object if included. This member is used to correlate the context between the two objects.
///
/// \[1\] The use of Null as a value for the id member in a Request object is discouraged, because this specification uses a value of Null for Responses with an unknown id. Also, because JSON-RPC 1.0 uses an id value of Null for Notifications this could cause confusion in handling.
///
/// \[2\] Fractional parts may be problematic, since many decimal fractions cannot be represented exactly as binary fractions.
sealed class RequestId {
  const RequestId();

  Object? toJson();

  factory RequestId.fromJson(Object? json, [String path = r'$']) {
    if (json == null) {
      return const RequestIdNull();
    }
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

/// The JSON-RPC `null` request id.
final class RequestIdNull extends RequestId {
  const RequestIdNull();

  @override
  Object? toJson() => null;

  @override
  bool operator ==(Object other) => other is RequestIdNull;

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() => 'RequestIdNull()';
}

/// A numeric JSON-RPC request id.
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

/// A string JSON-RPC request id.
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

/// The prompt turn was cancelled before the user responded.
///
/// When a client sends a `session/cancel` notification to cancel an ongoing
/// prompt turn, it MUST respond to all pending `session/request_permission`
/// requests with this `cancelled` outcome.
///
/// See protocol docs: [Cancellation](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#cancellation)
final class RequestPermissionOutcomeCancelled extends RequestPermissionOutcome {
  const RequestPermissionOutcomeCancelled({
    this.extra = const <String, Object?>{},
  });

  factory RequestPermissionOutcomeCancelled.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return RequestPermissionOutcomeCancelled(
      extra: AcpJson.extractExtra(map, _knownKeys),
    );
  }

  static const Set<String> _knownKeys = <String>{'outcome'};

  final Map<String, Object?> extra;

  @override
  String get discriminator => 'cancelled';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'outcome': 'cancelled',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionOutcomeCancelled &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => AcpJson.deepHash(extra);

  @override
  String toString() => 'RequestPermissionOutcomeCancelled(extra: $extra)';
}

/// The user selected one of the provided options.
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

/// Request for user permission to execute a tool call.
///
/// Sent when the agent needs authorization before performing a sensitive operation.
///
/// See protocol docs: [Requesting Permission](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#requesting-permission)
final class RequestPermissionRequest {
  const RequestPermissionRequest({
    required this.sessionId,
    required this.toolCall,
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
    toolCall: AcpJson.readRequired<ToolCallUpdate>(
      map,
      'toolCall',
      ToolCallUpdate.fromJson,
      parentPath: path,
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
    'toolCall',
    'options',
    '_meta',
  };

  /// The session ID for this request.
  final SessionId sessionId;

  /// Details about the tool call requiring permission.
  final ToolCallUpdate toolCall;

  /// Available permission options for the user to choose from.
  final List<PermissionOption> options;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'toolCall': toolCall.toJson(),
    'options': options.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  RequestPermissionRequest copyWith({
    SessionId? sessionId,
    ToolCallUpdate? toolCall,
    List<PermissionOption>? options,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => RequestPermissionRequest(
    sessionId: sessionId ?? this.sessionId,
    toolCall: toolCall ?? this.toolCall,
    options: options ?? this.options,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestPermissionRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.toolCall, toolCall) &&
          AcpJson.deepEquals(other.options, options) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(toolCall),
    AcpJson.deepHash(options),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'RequestPermissionRequest(sessionId: $sessionId, toolCall: $toolCall, options: $options, meta: $meta)';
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Foreground work is blocked on user action.
final class RequiresActionStateUpdate {
  const RequiresActionStateUpdate({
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

  /// The _meta property is reserved by ACP for additional metadata.
  /// Implementations MUST NOT make assumptions about values at these keys.
  /// Optional. Omitted and `null` mean no metadata for this state snapshot.
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  RequiresActionStateUpdate copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => RequiresActionStateUpdate(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequiresActionStateUpdate &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'RequiresActionStateUpdate(meta: $meta)';
}

/// A resource that the server is capable of reading, included in a prompt or tool call result.
final class ResourceLink {
  const ResourceLink({
    this.annotations,
    this.description,
    this.mimeType,
    required this.name,
    this.size,
    this.title,
    required this.uri,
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
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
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
    mimeType: AcpJson.readOptional<String>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    name: AcpJson.readRequired<String>(
      map,
      'name',
      AcpJson.expectString,
      parentPath: path,
    ),
    size: AcpJson.readOptional<int>(
      map,
      'size',
      AcpJson.expectInt,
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
    uri: AcpJson.readRequired<String>(
      map,
      'uri',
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
    'annotations',
    'description',
    'mimeType',
    'name',
    'size',
    'title',
    'uri',
    '_meta',
  };

  /// Optional annotations that help clients decide how to display or route this content.
  final Annotations? annotations;

  /// Optional human-readable details shown with this protocol object.
  final String? description;

  /// MIME type describing the encoded media payload.
  final String? mimeType;

  /// Human-readable name shown for this protocol object.
  final String name;

  /// Optional size of the linked resource in bytes, if known.
  final int? size;

  /// Optional display title for end-user UI.
  final String? title;

  /// URI associated with this resource or media payload.
  final String uri;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (annotations != null) 'annotations': annotations!.toJson(),
    if (description != null) 'description': description!,
    if (mimeType != null) 'mimeType': mimeType!,
    'name': name,
    if (size != null) 'size': size!,
    if (title != null) 'title': title!,
    'uri': uri,
    if (meta != null) '_meta': meta!,
  };

  ResourceLink copyWith({
    Object? annotations = acpUnset,
    Object? description = acpUnset,
    Object? mimeType = acpUnset,
    String? name,
    Object? size = acpUnset,
    Object? title = acpUnset,
    String? uri,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ResourceLink(
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    description: identical(description, acpUnset)
        ? this.description
        : description as String?,
    mimeType: identical(mimeType, acpUnset)
        ? this.mimeType
        : mimeType as String?,
    name: name ?? this.name,
    size: identical(size, acpUnset) ? this.size : size as int?,
    title: identical(title, acpUnset) ? this.title : title as String?,
    uri: uri ?? this.uri,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResourceLink &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.size, size) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.uri, uri) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(description),
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(name),
    AcpJson.deepHash(size),
    AcpJson.deepHash(title),
    AcpJson.deepHash(uri),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ResourceLink(annotations: $annotations, description: $description, mimeType: $mimeType, name: $name, size: $size, title: $title, uri: $uri, meta: $meta)';
}

/// Request parameters for resuming an existing session.
///
/// Resumes an existing session without returning previous messages (unlike `session/load`).
/// This is useful for agents that can resume sessions but don't implement full session loading.
///
/// Only available if the Agent supports the `sessionCapabilities.resume` capability.
final class ResumeSessionRequest {
  const ResumeSessionRequest({
    required this.sessionId,
    required this.cwd,
    this.additionalDirectories = const <String>[],
    this.mcpServers = const <McpServer>[],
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
    cwd: AcpJson.readRequired<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<String>>(
      map,
      'additionalDirectories',
      AcpJson.expectStringList,
      () => const <String>[],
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
    'sessionId',
    'cwd',
    'additionalDirectories',
    'mcpServers',
    'systemPrompt',
    'configOptions',
    '_meta',
  };

  /// The ID of the session to resume.
  final SessionId sessionId;

  /// The working directory for this session. Must be an absolute path.
  final String cwd;

  /// Additional workspace roots to activate for this session. Each path MUST be absolute.
  ///
  /// When omitted or empty, no additional roots are activated. When non-empty,
  /// this is the complete resulting additional-root list for the resumed
  /// session. It MAY differ from any previously used or reported list as long as
  /// the request `cwd` matches the session's `cwd`.
  final List<String> additionalDirectories;

  /// List of MCP servers to connect to for this session.
  final List<McpServer> mcpServers;

  /// System-level instructions for the resumed session.
  ///
  /// Optional. Omitted and `null` are equivalent. The Agent MAY then keep a
  /// system prompt it stored with the session or use its default instructions.
  /// Clients MUST only send this when the Agent advertises
  /// `sessionCapabilities.systemPrompt`, and SHOULD send the same value they used
  /// when the session was created.
  final SystemPrompt? systemPrompt;

  /// Initial values for the resumed session's configuration options.
  ///
  /// Clients MUST NOT send `configOptions` unless the Agent advertises
  /// `sessionCapabilities.options`. When they include the field, they MUST send an
  /// array. Omit it or send `[]` to use the session's restored values.
  ///
  /// The Agent applies the entries in order, as if the Client had called
  /// `session/set_config_option` once per entry after setup.
  ///
  /// The Agent MUST reject the request with `-32602` (Invalid params) if an entry does not
  /// match the schema or two entries have the same `configId`. It MUST ignore an entry if
  /// the `configId` is unknown, the `type` does not match the option, or the option does
  /// not accept the value at that point.
  ///
  /// The Agent MUST return the values the session actually has in `configOptions` in the
  /// response. It SHOULD NOT send `config_option_update` notifications for these entries.
  final List<InitialSessionConfigOption> configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'cwd': cwd,
    'additionalDirectories': additionalDirectories,
    'mcpServers': mcpServers.map<Object?>((item) => item.toJson()).toList(),
    if (systemPrompt != null) 'systemPrompt': systemPrompt!.toJson(),
    'configOptions': configOptions
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  ResumeSessionRequest copyWith({
    SessionId? sessionId,
    String? cwd,
    List<String>? additionalDirectories,
    List<McpServer>? mcpServers,
    Object? systemPrompt = acpUnset,
    List<InitialSessionConfigOption>? configOptions,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ResumeSessionRequest(
    sessionId: sessionId ?? this.sessionId,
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
      (other is ResumeSessionRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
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
    AcpJson.deepHash(sessionId),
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
      'ResumeSessionRequest(sessionId: $sessionId, cwd: $cwd, additionalDirectories: $additionalDirectories, mcpServers: $mcpServers, systemPrompt: $systemPrompt, configOptions: $configOptions, meta: $meta)';
}

/// Response from resuming an existing session.
final class ResumeSessionResponse {
  const ResumeSessionResponse({
    this.modes,
    this.configOptions,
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
    modes: AcpJson.readOptional<SessionModeState>(
      map,
      'modes',
      SessionModeState.fromJson,
      parentPath: path,
      defaultOnError: true,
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
    'modes',
    'configOptions',
    '_meta',
  };

  /// Initial mode state if supported by the Agent
  ///
  /// See protocol docs: [Session Modes](https://agentclientprotocol.com/protocol/v1/draft/session-modes)
  final SessionModeState? modes;

  /// Initial session configuration options if supported by the Agent.
  final List<SessionConfigOption>? configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (modes != null) 'modes': modes!.toJson(),
    if (configOptions != null)
      'configOptions': configOptions!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  ResumeSessionResponse copyWith({
    Object? modes = acpUnset,
    Object? configOptions = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ResumeSessionResponse(
    modes: identical(modes, acpUnset) ? this.modes : modes as SessionModeState?,
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as List<SessionConfigOption>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResumeSessionResponse &&
          AcpJson.deepEquals(other.modes, modes) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(modes),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ResumeSessionResponse(modes: $modes, configOptions: $configOptions, meta: $meta)';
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
  const RunningStateUpdate({this.meta, this.extra = const <String, Object?>{}});

  factory RunningStateUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static RunningStateUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => RunningStateUpdate(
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

  /// The _meta property is reserved by ACP for additional metadata.
  /// Implementations MUST NOT make assumptions about values at these keys.
  /// Optional. Omitted and `null` mean no metadata for this state snapshot.
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  RunningStateUpdate copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => RunningStateUpdate(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RunningStateUpdate &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'RunningStateUpdate(meta: $meta)';
}

/// The user selected one of the provided options.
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

  /// The ID of the option the user selected.
  final PermissionOptionId optionId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// Supplying `{}` means the agent supports the `additionalDirectories` field on
/// supported session lifecycle requests. Agents that also support
/// `session/list` may return `SessionInfo.additionalDirectories` to report the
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Capabilities for `session/archive` and `session/unarchive`.
///
/// Supplying `{}` means the agent supports both methods, the `archived` filter on
/// `session/list`, and `SessionInfo.archived`.
final class SessionArchiveCapabilities {
  const SessionArchiveCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionArchiveCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionArchiveCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionArchiveCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionArchiveCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionArchiveCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionArchiveCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionArchiveCapabilities(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Which sessions `session/list` returns based on their archive state.
///
/// Unknown values are preserved so they can be stored, proxied, or forwarded. An Agent MUST
/// return `-32602` for a value it does not support rather than treating it as `exclude`.
extension type const SessionArchiveFilter(String value) {
  factory SessionArchiveFilter.fromJson(Object? json, [String path = r'$']) =>
      SessionArchiveFilter(AcpJson.expectString(json, path));

  /// Only sessions that are not archived. This is the default.
  static const SessionArchiveFilter exclude = SessionArchiveFilter('exclude');

  /// Both archived sessions and sessions that are not archived.
  static const SessionArchiveFilter include = SessionArchiveFilter('include');

  /// Only archived sessions.
  static const SessionArchiveFilter only = SessionArchiveFilter('only');

  /// All specification-defined values for [SessionArchiveFilter].
  static const List<SessionArchiveFilter> values = <SessionArchiveFilter>[
    exclude,
    include,
    only,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Session capabilities supported by the agent.
///
/// As a baseline, all Agents **MUST** support `session/new`, `session/prompt`, `session/cancel`, and `session/update`.
///
/// Optionally, they **MAY** support other session methods and notifications by specifying additional capabilities.
///
/// Note: `session/load` is still handled by the top-level `loadSession` capability. This will be unified in future versions of the protocol.
///
/// See protocol docs: [Session Capabilities](https://agentclientprotocol.com/protocol/v1/draft/initialization#session-capabilities)
final class SessionCapabilities {
  const SessionCapabilities({
    this.list,
    this.delete,
    this.additionalDirectories,
    this.systemPrompt,
    this.fork,
    this.archive,
    this.status,
    this.options,
    this.title,
    this.resume,
    this.close,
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
    list: AcpJson.readOptional<SessionListCapabilities>(
      map,
      'list',
      SessionListCapabilities.fromJson,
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
    fork: AcpJson.readOptional<SessionForkCapabilities>(
      map,
      'fork',
      SessionForkCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    archive: AcpJson.readOptional<SessionArchiveCapabilities>(
      map,
      'archive',
      SessionArchiveCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    status: AcpJson.readOptional<SessionStatusCapabilities>(
      map,
      'status',
      SessionStatusCapabilities.fromJson,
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
    resume: AcpJson.readOptional<SessionResumeCapabilities>(
      map,
      'resume',
      SessionResumeCapabilities.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    close: AcpJson.readOptional<SessionCloseCapabilities>(
      map,
      'close',
      SessionCloseCapabilities.fromJson,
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
    'list',
    'delete',
    'additionalDirectories',
    'systemPrompt',
    'fork',
    'archive',
    'status',
    'options',
    'title',
    'resume',
    'close',
    '_meta',
  };

  /// Whether the agent supports `session/list`.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports listing sessions.
  final SessionListCapabilities? list;

  /// Whether the agent supports `session/delete`.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports deleting sessions from `session/list`.
  final SessionDeleteCapabilities? delete;

  /// Whether the agent supports `additionalDirectories` on supported session lifecycle requests.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports `additionalDirectories` on
  /// supported session lifecycle requests.
  ///
  /// Agents that also support `session/list` may return
  /// `SessionInfo.additionalDirectories` to report the complete ordered
  /// additional-root list associated with a listed session.
  final SessionAdditionalDirectoriesCapabilities? additionalDirectories;

  /// Whether the agent supports `systemPrompt` on session lifecycle requests.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports `systemPrompt` in `append` mode.
  final SessionSystemPromptCapabilities? systemPrompt;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Whether the agent supports `session/fork`.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports forking sessions.
  final SessionForkCapabilities? fork;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Whether the agent supports `session/archive` and `session/unarchive`.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports both methods, the `archived` filter on
  /// `session/list`, and `SessionInfo.archived`. Agents that advertise it MUST also advertise `sessionCapabilities.list`.
  final SessionArchiveCapabilities? archive;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Whether the agent supports `session/status`.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports checking session status.
  final SessionStatusCapabilities? status;

  /// Whether the Agent supports `session/options`.
  ///
  /// Optional. Omitted or `null` both mean the Agent does not advertise support.
  /// Supplying `{}` means the Agent supports `session/options` and accepts initial
  /// config option values on session setup requests.
  final SessionOptionsCapabilities? options;

  /// Whether the Agent supports `session/set_title`.
  ///
  /// Optional. Omitted or `null` both mean the Agent does not advertise support.
  /// Supplying `{}` means Clients can set session titles.
  ///
  /// Agents report titles through `session/list` and `session_info_update` whether or not
  /// they advertise this capability.
  final SessionTitleCapabilities? title;

  /// Whether the agent supports `session/resume`.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports resuming sessions.
  final SessionResumeCapabilities? resume;

  /// Whether the agent supports `session/close`.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports closing sessions.
  final SessionCloseCapabilities? close;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (list != null) 'list': list!.toJson(),
    if (delete != null) 'delete': delete!.toJson(),
    if (additionalDirectories != null)
      'additionalDirectories': additionalDirectories!.toJson(),
    if (systemPrompt != null) 'systemPrompt': systemPrompt!.toJson(),
    if (fork != null) 'fork': fork!.toJson(),
    if (archive != null) 'archive': archive!.toJson(),
    if (status != null) 'status': status!.toJson(),
    if (options != null) 'options': options!.toJson(),
    if (title != null) 'title': title!.toJson(),
    if (resume != null) 'resume': resume!.toJson(),
    if (close != null) 'close': close!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SessionCapabilities copyWith({
    Object? list = acpUnset,
    Object? delete = acpUnset,
    Object? additionalDirectories = acpUnset,
    Object? systemPrompt = acpUnset,
    Object? fork = acpUnset,
    Object? archive = acpUnset,
    Object? status = acpUnset,
    Object? options = acpUnset,
    Object? title = acpUnset,
    Object? resume = acpUnset,
    Object? close = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionCapabilities(
    list: identical(list, acpUnset)
        ? this.list
        : list as SessionListCapabilities?,
    delete: identical(delete, acpUnset)
        ? this.delete
        : delete as SessionDeleteCapabilities?,
    additionalDirectories: identical(additionalDirectories, acpUnset)
        ? this.additionalDirectories
        : additionalDirectories as SessionAdditionalDirectoriesCapabilities?,
    systemPrompt: identical(systemPrompt, acpUnset)
        ? this.systemPrompt
        : systemPrompt as SessionSystemPromptCapabilities?,
    fork: identical(fork, acpUnset)
        ? this.fork
        : fork as SessionForkCapabilities?,
    archive: identical(archive, acpUnset)
        ? this.archive
        : archive as SessionArchiveCapabilities?,
    status: identical(status, acpUnset)
        ? this.status
        : status as SessionStatusCapabilities?,
    options: identical(options, acpUnset)
        ? this.options
        : options as SessionOptionsCapabilities?,
    title: identical(title, acpUnset)
        ? this.title
        : title as SessionTitleCapabilities?,
    resume: identical(resume, acpUnset)
        ? this.resume
        : resume as SessionResumeCapabilities?,
    close: identical(close, acpUnset)
        ? this.close
        : close as SessionCloseCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionCapabilities &&
          AcpJson.deepEquals(other.list, list) &&
          AcpJson.deepEquals(other.delete, delete) &&
          AcpJson.deepEquals(
            other.additionalDirectories,
            additionalDirectories,
          ) &&
          AcpJson.deepEquals(other.systemPrompt, systemPrompt) &&
          AcpJson.deepEquals(other.fork, fork) &&
          AcpJson.deepEquals(other.archive, archive) &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.options, options) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.resume, resume) &&
          AcpJson.deepEquals(other.close, close) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(list),
    AcpJson.deepHash(delete),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(systemPrompt),
    AcpJson.deepHash(fork),
    AcpJson.deepHash(archive),
    AcpJson.deepHash(status),
    AcpJson.deepHash(options),
    AcpJson.deepHash(title),
    AcpJson.deepHash(resume),
    AcpJson.deepHash(close),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionCapabilities(list: $list, delete: $delete, additionalDirectories: $additionalDirectories, systemPrompt: $systemPrompt, fork: $fork, archive: $archive, status: $status, options: $options, title: $title, resume: $resume, close: $close, meta: $meta)';
}

/// Capabilities for the `session/close` method.
///
/// Supplying `{}` means the agent supports closing sessions.
final class SessionCloseCapabilities {
  const SessionCloseCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionCloseCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionCloseCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionCloseCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionCloseCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionCloseCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionCloseCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionCloseCapabilities(meta: $meta)';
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

  /// Unique identifier for the configuration option.
  SessionConfigId get id;

  /// Human-readable label for the option.
  String get name;

  /// Optional description for the Client to display to the user.
  String? get description;

  /// Optional semantic category for this option (UX only).
  SessionConfigOptionCategory? get category;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    required this.id,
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
      id: AcpJson.readRequired<SessionConfigId>(
        map,
        'id',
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
    'id',
    'name',
    'description',
    'category',
    '_meta',
  };

  @override
  final SessionConfigId id;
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
    'id': id,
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
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.category, category) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(category),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigOptionSelect(id: $id, name: $name, description: $description, category: $category, meta: $meta, value: $value, extra: $extra)';
}

/// Boolean on/off toggle.
final class SessionConfigOptionBoolean extends SessionConfigOption {
  const SessionConfigOptionBoolean({
    required this.id,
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
      id: AcpJson.readRequired<SessionConfigId>(
        map,
        'id',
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
    'id',
    'name',
    'description',
    'category',
    '_meta',
  };

  @override
  final SessionConfigId id;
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
    'id': id,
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
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.category, category) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(category),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(value),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigOptionBoolean(id: $id, name: $name, description: $description, category: $category, meta: $meta, value: $value, extra: $extra)';
}

/// Forward-compatible fallback for unrecognized [SessionConfigOption] variants.
final class SessionConfigOptionUnknown extends SessionConfigOption {
  const SessionConfigOptionUnknown({
    required this.id,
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
      id: AcpJson.readRequired<SessionConfigId>(
        map,
        'id',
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
  final SessionConfigId id;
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

/// Session configuration option capabilities supported by the client.
final class SessionConfigOptionsCapabilities {
  const SessionConfigOptionsCapabilities({
    this.boolean,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionConfigOptionsCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionConfigOptionsCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionConfigOptionsCapabilities(
    boolean: AcpJson.readOptional<BooleanConfigOptionCapabilities>(
      map,
      'boolean',
      BooleanConfigOptionCapabilities.fromJson,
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

  static const Set<String> _knownKeys = <String>{'boolean', '_meta'};

  /// Whether the client supports boolean session configuration options.
  ///
  /// Optional. Omitted or `null` both mean the client does not advertise support.
  /// Supplying `{}` means agents may include `type: "boolean"` entries in
  /// `configOptions`, and the client may send `session/set_config_option`
  /// requests with `type: "boolean"` and a boolean `value`.
  final BooleanConfigOptionCapabilities? boolean;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (boolean != null) 'boolean': boolean!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SessionConfigOptionsCapabilities copyWith({
    Object? boolean = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionConfigOptionsCapabilities(
    boolean: identical(boolean, acpUnset)
        ? this.boolean
        : boolean as BooleanConfigOptionCapabilities?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigOptionsCapabilities &&
          AcpJson.deepEquals(other.boolean, boolean) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(boolean),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigOptionsCapabilities(boolean: $boolean, meta: $meta)';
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

  /// The currently selected value.
  final SessionConfigValueId currentValue;

  /// The set of selectable options.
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
    required this.group,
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
    group: AcpJson.readRequired<SessionConfigGroupId>(
      map,
      'group',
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
    'group',
    'name',
    'options',
    '_meta',
  };

  /// Unique identifier for this group.
  final SessionConfigGroupId group;

  /// Human-readable label for this group.
  final String name;

  /// The set of option values in this group.
  final List<SessionConfigSelectOption> options;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'group': group,
    'name': name,
    'options': options.map<Object?>((item) => item.toJson()).toList(),
    if (meta != null) '_meta': meta!,
  };

  SessionConfigSelectGroup copyWith({
    SessionConfigGroupId? group,
    String? name,
    List<SessionConfigSelectOption>? options,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionConfigSelectGroup(
    group: group ?? this.group,
    name: name ?? this.name,
    options: options ?? this.options,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionConfigSelectGroup &&
          AcpJson.deepEquals(other.group, group) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.options, options) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(group),
    AcpJson.deepHash(name),
    AcpJson.deepHash(options),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionConfigSelectGroup(group: $group, name: $name, options: $options, meta: $meta)';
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

  /// Human-readable label for this option value.
  final String name;

  /// Optional description for this option value.
  final String? description;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Client support for `cursor_update` session updates.
///
/// See the [Session Cursors RFD](https://agentclientprotocol.com/rfds/session-cursors).
typedef SessionCursorsCapabilities = Map<String, Object?>;

/// Capabilities for the `session/delete` method.
///
/// Supplying `{}` means the agent supports deleting sessions from `session/list`.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Capabilities for the `session/fork` method.
///
/// Supplying `{}` means the agent supports forking sessions.
final class SessionForkCapabilities {
  const SessionForkCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionForkCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionForkCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionForkCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionForkCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionForkCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionForkCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionForkCapabilities(meta: $meta)';
}

/// A unique identifier for a conversation session between a client and agent.
///
/// Each session has its own context, conversation history, and state, so one
/// agent can run several independent sessions.
///
/// See protocol docs: [Session ID](https://agentclientprotocol.com/protocol/v1/draft/session-setup#session-id)
typedef SessionId = String;

/// Information about a session returned by session/list
final class SessionInfo {
  const SessionInfo({
    required this.sessionId,
    required this.cwd,
    this.additionalDirectories,
    this.title,
    this.updatedAt,
    this.archived,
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
    cwd: AcpJson.readRequired<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readOptional<List<String>>(
      map,
      'additionalDirectories',
      (v, p) => AcpJson.expectStringList(v, p, true),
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
    updatedAt: AcpJson.readOptional<String>(
      map,
      'updatedAt',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
    archived: AcpJson.readOptional<bool>(
      map,
      'archived',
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
    'sessionId',
    'cwd',
    'additionalDirectories',
    'title',
    'updatedAt',
    'archived',
    '_meta',
  };

  /// Unique identifier for the session
  final SessionId sessionId;

  /// The working directory for this session. Must be an absolute path.
  final String cwd;

  /// Additional workspace roots reported for this session. Each path MUST be absolute.
  ///
  /// When present, this is the complete ordered additional-root list reported
  /// by the Agent. Omitted and empty values are equivalent: the response
  /// reports no additional roots.
  final List<String>? additionalDirectories;

  /// Human-readable title for the session
  final String? title;

  /// ISO 8601 timestamp of last activity
  final String? updatedAt;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Whether the session is archived.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the archive state is not reported.
  /// Agents that advertise the `sessionCapabilities.archive` capability MUST include it on every listed session.
  final bool? archived;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'cwd': cwd,
    if (additionalDirectories != null)
      'additionalDirectories': additionalDirectories!,
    if (title != null) 'title': title!,
    if (updatedAt != null) 'updatedAt': updatedAt!,
    if (archived != null) 'archived': archived!,
    if (meta != null) '_meta': meta!,
  };

  SessionInfo copyWith({
    SessionId? sessionId,
    String? cwd,
    Object? additionalDirectories = acpUnset,
    Object? title = acpUnset,
    Object? updatedAt = acpUnset,
    Object? archived = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionInfo(
    sessionId: sessionId ?? this.sessionId,
    cwd: cwd ?? this.cwd,
    additionalDirectories: identical(additionalDirectories, acpUnset)
        ? this.additionalDirectories
        : additionalDirectories as List<String>?,
    title: identical(title, acpUnset) ? this.title : title as String?,
    updatedAt: identical(updatedAt, acpUnset)
        ? this.updatedAt
        : updatedAt as String?,
    archived: identical(archived, acpUnset) ? this.archived : archived as bool?,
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
          AcpJson.deepEquals(other.archived, archived) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(cwd),
    AcpJson.deepHash(additionalDirectories),
    AcpJson.deepHash(title),
    AcpJson.deepHash(updatedAt),
    AcpJson.deepHash(archived),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionInfo(sessionId: $sessionId, cwd: $cwd, additionalDirectories: $additionalDirectories, title: $title, updatedAt: $updatedAt, archived: $archived, meta: $meta)';
}

/// Update to session metadata. All fields are optional to support partial updates.
///
/// Agents send this notification to update session information like title or custom metadata.
/// Clients can use it to keep session titles and state current.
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

  /// Human-readable title for the session. Set to null to clear.
  final String? title;

  /// ISO 8601 timestamp of last activity. Set to null to clear.
  final String? updatedAt;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Capabilities for the `session/list` method.
///
/// Supplying `{}` means the agent supports listing sessions.
final class SessionListCapabilities {
  const SessionListCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionListCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionListCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionListCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionListCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionListCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionListCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionListCapabilities(meta: $meta)';
}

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

  /// Omitted leaves content unchanged. `null` or `[]` clears it.
  /// A non-empty array replaces all content.
  final List<ContentBlock>? content;

  /// Omitted leaves metadata unchanged. `null` removes it.
  ///
  /// Implementations MUST NOT make assumptions about values in `_meta`.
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

  /// Optional and nullable chunk-scoped metadata. Omitted or `null` means none.
  ///
  /// Implementations MUST NOT make assumptions about values in `_meta`.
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

/// A mode the agent can operate in.
///
/// See protocol docs: [Session Modes](https://agentclientprotocol.com/protocol/v1/draft/session-modes)
final class SessionMode {
  const SessionMode({
    required this.id,
    required this.name,
    this.description,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionMode.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionMode _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionMode(
    id: AcpJson.readRequired<SessionModeId>(
      map,
      'id',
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
    'id',
    'name',
    'description',
    '_meta',
  };

  /// Stable identifier used to refer to this protocol object in later messages.
  final SessionModeId id;

  /// Human-readable name shown for this protocol object.
  final String name;

  /// Optional human-readable details shown with this protocol object.
  final String? description;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'id': id,
    'name': name,
    if (description != null) 'description': description!,
    if (meta != null) '_meta': meta!,
  };

  SessionMode copyWith({
    SessionModeId? id,
    String? name,
    Object? description = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionMode(
    id: id ?? this.id,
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
      (other is SessionMode &&
          AcpJson.deepEquals(other.id, id) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.description, description) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(id),
    AcpJson.deepHash(name),
    AcpJson.deepHash(description),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionMode(id: $id, name: $name, description: $description, meta: $meta)';
}

/// Unique identifier for a Session Mode.
typedef SessionModeId = String;

/// The set of modes and the one currently active.
final class SessionModeState {
  const SessionModeState({
    required this.currentModeId,
    required this.availableModes,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionModeState.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionModeState _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionModeState(
    currentModeId: AcpJson.readRequired<SessionModeId>(
      map,
      'currentModeId',
      AcpJson.expectString,
      parentPath: path,
    ),
    availableModes: AcpJson.readRequired<List<SessionMode>>(
      map,
      'availableModes',
      (v, p) => AcpJson.expectList<SessionMode>(
        v,
        SessionMode.fromJson,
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
    'currentModeId',
    'availableModes',
    '_meta',
  };

  /// The current mode the Agent is in.
  final SessionModeId currentModeId;

  /// The set of modes that the Agent can operate in
  final List<SessionMode> availableModes;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'currentModeId': currentModeId,
    'availableModes': availableModes
        .map<Object?>((item) => item.toJson())
        .toList(),
    if (meta != null) '_meta': meta!,
  };

  SessionModeState copyWith({
    SessionModeId? currentModeId,
    List<SessionMode>? availableModes,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionModeState(
    currentModeId: currentModeId ?? this.currentModeId,
    availableModes: availableModes ?? this.availableModes,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionModeState &&
          AcpJson.deepEquals(other.currentModeId, currentModeId) &&
          AcpJson.deepEquals(other.availableModes, availableModes) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(currentModeId),
    AcpJson.deepHash(availableModes),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionModeState(currentModeId: $currentModeId, availableModes: $availableModes, meta: $meta)';
}

/// Notification containing a session update from the agent.
///
/// Used to stream real-time progress and results during prompt processing.
///
/// See protocol docs: [Agent Reports Output](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#3-agent-reports-output)
final class SessionNotification {
  const SessionNotification({
    required this.sessionId,
    required this.update,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionNotification.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionNotification _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionNotification(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'update': update.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SessionNotification copyWith({
    SessionId? sessionId,
    SessionUpdate? update,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionNotification(
    sessionId: sessionId ?? this.sessionId,
    update: update ?? this.update,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionNotification &&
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
      'SessionNotification(sessionId: $sessionId, update: $update, meta: $meta)';
}

/// Capabilities for the `session/options` method.
///
/// Supplying `{}` means the Agent supports `session/options` and accepts initial config
/// option values on session setup requests.
///
/// See protocol docs: [Checking support](https://agentclientprotocol.com/protocol/v1/draft/session-config-options#checking-support)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// Only available if the Agent supports the `sessionCapabilities.options` capability.
///
/// When it answers `session/options`, the Agent MUST NOT create or resume a session, send
/// `session/update` notifications, add an entry to `session/list`, or change an existing
/// session. It SHOULD NOT connect to MCP servers. It MAY start a process to learn its
/// options, and the same rules apply to that process.
///
/// See protocol docs: [Querying options](https://agentclientprotocol.com/protocol/v1/draft/session-config-options#querying-options)
final class SessionOptionsRequest {
  const SessionOptionsRequest({
    required this.cwd,
    this.additionalDirectories = const <String>[],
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
    cwd: AcpJson.readRequired<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
    ),
    additionalDirectories: AcpJson.readWithDefault<List<String>>(
      map,
      'additionalDirectories',
      AcpJson.expectStringList,
      () => const <String>[],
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
  final String cwd;

  /// Additional workspace roots the session would use alongside `cwd`.
  ///
  /// If a Client includes `additionalDirectories`, it MUST send an array of absolute
  /// paths. Omit the field or send `[]` to use `cwd` as the only workspace root.
  final List<String> additionalDirectories;

  /// The ID of an existing session.
  ///
  /// Optional. Omitted and `null` are equivalent and mean a new session.
  /// Clients MUST NOT send `sessionId` unless the Agent supports at least one
  /// of these methods.
  ///
  /// - `session/load` (`loadSession`)
  /// - `session/resume` (`sessionCapabilities.resume`)
  /// - `session/fork` (`sessionCapabilities.fork`)
  ///
  /// For an existing session, the Agent returns the options that `session/load`
  /// or `session/resume` would return for the same `cwd` and `additionalDirectories`.
  /// The same `cwd` rules apply.
  ///
  /// The Agent doesn't require the session to be active on this connection.
  /// If the session does not exist, the Agent MUST respond with `-32002`
  /// (Resource not found).
  final SessionId? sessionId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    String? cwd,
    List<String>? additionalDirectories,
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
/// Agents MUST NOT return `type: "boolean"` options unless the Client advertised
/// `clientCapabilities.session.configOptions.boolean`.
///
/// See protocol docs: [Querying options](https://agentclientprotocol.com/protocol/v1/draft/session-config-options#querying-options)
final class SessionOptionsResponse {
  const SessionOptionsResponse({
    this.modes,
    this.configOptions,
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
    modes: AcpJson.readOptional<SessionModeState>(
      map,
      'modes',
      SessionModeState.fromJson,
      parentPath: path,
      defaultOnError: true,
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
    'modes',
    'configOptions',
    '_meta',
  };

  /// The mode state the session would start with, if the Agent supports modes.
  ///
  /// See protocol docs: [Session Modes](https://agentclientprotocol.com/protocol/v1/draft/session-modes)
  final SessionModeState? modes;

  /// The config options the session would start with. They follow the same rules as
  /// `configOptions` in the `session/new` response.
  ///
  /// Optional. Omitted, `null`, or empty means no config options are advertised.
  final List<SessionConfigOption>? configOptions;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (modes != null) 'modes': modes!.toJson(),
    if (configOptions != null)
      'configOptions': configOptions!
          .map<Object?>((item) => item.toJson())
          .toList(),
    if (meta != null) '_meta': meta!,
  };

  SessionOptionsResponse copyWith({
    Object? modes = acpUnset,
    Object? configOptions = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionOptionsResponse(
    modes: identical(modes, acpUnset) ? this.modes : modes as SessionModeState?,
    configOptions: identical(configOptions, acpUnset)
        ? this.configOptions
        : configOptions as List<SessionConfigOption>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionOptionsResponse &&
          AcpJson.deepEquals(other.modes, modes) &&
          AcpJson.deepEquals(other.configOptions, configOptions) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(modes),
    AcpJson.deepHash(configOptions),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SessionOptionsResponse(modes: $modes, configOptions: $configOptions, meta: $meta)';
}

/// A display-only reference to a session the tool call operates on.
///
/// For example, a tool call that waits for several subagents can include
/// one reference for each child.
///
/// The Client already knows the session ID from session setup or a
/// `subagent_update` announcement, with one exception. A replayed tool call
/// can keep the recorded ID of an unavailable session.
///
/// A reference does not announce a session, establish ownership, or give
/// the Client control over it. It does not show whether the session received
/// or finished any work.
///
/// See protocol docs: [Sessions](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#sessions)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Capabilities for the `session/resume` method.
///
/// Supplying `{}` means the agent supports resuming sessions.
final class SessionResumeCapabilities {
  const SessionResumeCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionResumeCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionResumeCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionResumeCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionResumeCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionResumeCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionResumeCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionResumeCapabilities(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Whether the Agent has a session in memory, as reported by `session/status`.
extension type const SessionStatus(String value) {
  factory SessionStatus.fromJson(Object? json, [String path = r'$']) =>
      SessionStatus(AcpJson.expectString(json, path));

  /// The Agent has the session in memory, for any connection.
  ///
  /// This does not mean the requesting connection is attached to it. A Client that did
  /// not create or resume the session on its own connection MUST still call
  /// `session/load` or `session/resume` before sending `session/prompt` or expecting
  /// `session/update` notifications.
  static const SessionStatus open = SessionStatus('open');

  /// The Agent knows the session and can resume it, but does not have it in memory.
  ///
  /// The Client can call `session/load` or `session/resume` to start it.
  static const SessionStatus saved = SessionStatus('saved');

  /// All specification-defined values for [SessionStatus].
  static const List<SessionStatus> values = <SessionStatus>[open, saved];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Capabilities for the `session/status` method.
///
/// Supplying `{}` means the agent supports checking session status.
final class SessionStatusCapabilities {
  const SessionStatusCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionStatusCapabilities.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static SessionStatusCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionStatusCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SessionStatusCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionStatusCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionStatusCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionStatusCapabilities(meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for checking the status of a session.
///
/// Only available if the Agent supports the `sessionCapabilities.status` capability.
///
/// `session/status` MUST NOT have side effects. The Agent does not load, resume, create,
/// close, or change the session, and does not attach the requesting connection to it.
/// A session the Agent does not know gets `-32002` with the requested `sessionId` in `data`.
final class SessionStatusRequest {
  const SessionStatusRequest({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionStatusRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionStatusRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionStatusRequest(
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

  /// The ID of the session to check.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  SessionStatusRequest copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionStatusRequest(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionStatusRequest &&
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
      'SessionStatusRequest(sessionId: $sessionId, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Response from checking the status of a session.
///
/// The result is a snapshot. A session reported `open` may be closed or evicted before
/// the Client's next request.
final class SessionStatusResponse {
  const SessionStatusResponse({
    required this.status,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SessionStatusResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SessionStatusResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SessionStatusResponse(
    status: AcpJson.readRequired<SessionStatus>(
      map,
      'status',
      SessionStatus.fromJson,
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

  static const Set<String> _knownKeys = <String>{'status', '_meta'};

  /// Whether the Agent has the session in memory.
  ///
  /// Required. Clients MUST treat a value they do not recognize as `saved`.
  final SessionStatus status;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'status': status.toJson(),
    if (meta != null) '_meta': meta!,
  };

  SessionStatusResponse copyWith({
    SessionStatus? status,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SessionStatusResponse(
    status: status ?? this.status,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionStatusResponse &&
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
  String toString() => 'SessionStatusResponse(status: $status, meta: $meta)';
}

/// Capabilities for client-provided system prompts.
///
/// Supplying `{}` means the agent supports `systemPrompt` on session lifecycle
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

  /// Delivery modes the agent supports in addition to `append`.
  ///
  /// Optional. Omitted or `null` both mean the agent supports only `append`.
  final SessionSystemPromptModeCapabilities? mode;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// System prompt delivery modes the agent supports in addition to `append`.
///
/// `append` has no entry because every agent advertising
/// `sessionCapabilities.systemPrompt` supports it.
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

  /// Whether the agent supports `override` mode.
  ///
  /// Optional. Omitted or `null` both mean the agent does not advertise support.
  /// Supplying `{}` means the agent supports replacing its built-in default
  /// instructions with the client-provided system prompt.
  final SessionSystemPromptOverrideCapabilities? overrideField;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// Supplying `{}` means the agent supports replacing its built-in default
/// instructions with the client-provided system prompt.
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// See protocol docs: [Checking support](https://agentclientprotocol.com/protocol/v1/draft/session-titles#checking-support)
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Different types of updates that can be sent during session processing.
///
/// These updates provide real-time feedback about the agent's progress.
///
/// See protocol docs: [Agent Reports Output](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#3-agent-reports-output)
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
      case 'agent_message_chunk':
        return SessionUpdateAgentMessageChunk.fromJson(map, path);
      case 'agent_thought_chunk':
        return SessionUpdateAgentThoughtChunk.fromJson(map, path);
      case 'tool_call':
        return SessionUpdateToolCall.fromJson(map, path);
      case 'tool_call_update':
        return SessionUpdateToolCallUpdate.fromJson(map, path);
      case 'plan':
        return SessionUpdatePlan.fromJson(map, path);
      case 'plan_update':
        return SessionUpdatePlanUpdate.fromJson(map, path);
      case 'plan_removed':
        return SessionUpdatePlanRemoved.fromJson(map, path);
      case 'available_commands_update':
        return SessionUpdateAvailableCommandsUpdate.fromJson(map, path);
      case 'current_mode_update':
        return SessionUpdateCurrentModeUpdate.fromJson(map, path);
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
      case 'prompt_suggestions_update':
        return SessionUpdatePromptSuggestionsUpdate.fromJson(map, path);
      case 'cursor_update':
        return SessionUpdateCursorUpdate.fromJson(map, path);
      case 'token_usage':
        return SessionUpdateTokenUsage.fromJson(map, path);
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

/// A chunk of the agent's response being streamed.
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

/// A chunk of the agent's internal reasoning being streamed.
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

/// Notification that a new tool call has been initiated.
final class SessionUpdateToolCall extends SessionUpdate {
  const SessionUpdateToolCall(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateToolCall.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateToolCall(
      ToolCall._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final ToolCall value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'tool_call';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'tool_call',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateToolCall &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdateToolCall(value: $value, extra: $extra)';
}

/// Update on the status or results of a tool call.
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

/// The agent's execution plan for complex tasks.
/// See protocol docs: [Agent Plan](https://agentclientprotocol.com/protocol/v1/draft/agent-plan)
final class SessionUpdatePlan extends SessionUpdate {
  const SessionUpdatePlan(this.value, {this.extra = const <String, Object?>{}});

  factory SessionUpdatePlan.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdatePlan(Plan._fromMap(map, path, _delegatedOmitKeys));
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final Plan value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'plan';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'plan',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdatePlan &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdatePlan(value: $value, extra: $extra)';
}

/// Replaces the plan with this ID. Agents MUST NOT send this update unless
/// the Client advertised `plan`.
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

/// Removes the plan with this ID. Agents MUST NOT send this update unless
/// the Client advertised `plan`.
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

/// The current mode of the session has changed
///
/// See protocol docs: [Session Modes](https://agentclientprotocol.com/protocol/v1/draft/session-modes)
final class SessionUpdateCurrentModeUpdate extends SessionUpdate {
  const SessionUpdateCurrentModeUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateCurrentModeUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateCurrentModeUpdate(
      CurrentModeUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final CurrentModeUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'current_mode_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'current_mode_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateCurrentModeUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateCurrentModeUpdate(value: $value, extra: $extra)';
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
/// Agents MUST only send this update when the Client advertised
/// the `session.notices` Client capability.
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
///
/// Agents MUST only send this update when the Client advertised
/// the `session.compaction` Client capability.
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
///
/// Agents MUST only send this update when the Client advertised
/// the `session.compaction` Client capability.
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Replaces the session's current list of prompt suggestions.
///
/// Agents MUST only send this update when the Client advertised
/// the `session.promptSuggestions` Client capability.
final class SessionUpdatePromptSuggestionsUpdate extends SessionUpdate {
  const SessionUpdatePromptSuggestionsUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdatePromptSuggestionsUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdatePromptSuggestionsUpdate(
      PromptSuggestionsUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final PromptSuggestionsUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'prompt_suggestions_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'prompt_suggestions_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdatePromptSuggestionsUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdatePromptSuggestionsUpdate(value: $value, extra: $extra)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// A session cursor has been announced or its capabilities have changed.
///
/// Agents MUST only send this update when the Client advertised
/// the `session.cursors` Client capability.
final class SessionUpdateCursorUpdate extends SessionUpdate {
  const SessionUpdateCursorUpdate(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateCursorUpdate.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateCursorUpdate(
      CursorUpdate._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final CursorUpdate value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'cursor_update';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'cursor_update',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateCursorUpdate &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() =>
      'SessionUpdateCursorUpdate(value: $value, extra: $extra)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Reports the tokens that a completed model call used.
///
/// Agents MUST only send this update when the Client advertised
/// the `session.tokenUsage` Client capability.
final class SessionUpdateTokenUsage extends SessionUpdate {
  const SessionUpdateTokenUsage(
    this.value, {
    this.extra = const <String, Object?>{},
  });

  factory SessionUpdateTokenUsage.fromJson(Object? json, [String path = r'$']) {
    final map = AcpJson.expectMap(json, path);
    return SessionUpdateTokenUsage(
      TokenUsage._fromMap(map, path, _delegatedOmitKeys),
    );
  }

  static const Set<String> _delegatedOmitKeys = <String>{'sessionUpdate'};

  final TokenUsage value;
  final Map<String, Object?> extra;

  @override
  String get discriminator => 'token_usage';

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    ...value.toJson(),
    'sessionUpdate': 'token_usage',
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionUpdateTokenUsage &&
          AcpJson.deepEquals(other.value, value) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(value), AcpJson.deepHash(extra));

  @override
  String toString() => 'SessionUpdateTokenUsage(value: $value, extra: $extra)';
}

/// Announces a child session created and owned by this session, or updates
/// that ownership association's metadata.
///
/// Agents MUST only send this update when the Client advertised
/// the `subagents` Client capability.
///
/// See protocol docs: [Subagents](https://agentclientprotocol.com/protocol/v1/draft/subagents)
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
///
/// Agents MUST only send this update when the Client advertised
/// the `subagents` Client capability.
///
/// See protocol docs: [Session-directed messages](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#session-directed-messages)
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
///
/// Agents MUST only send this update when the Client advertised
/// the `subagents` Client capability.
///
/// See protocol docs: [Session-directed messages](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#session-directed-messages)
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for `providers/set`.
///
/// Replaces the full configuration for one provider ID.
final class SetProviderRequest {
  const SetProviderRequest({
    required this.providerId,
    required this.apiType,
    required this.baseUrl,
    this.headers,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SetProviderRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SetProviderRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SetProviderRequest(
    providerId: AcpJson.readRequired<ProviderId>(
      map,
      'providerId',
      AcpJson.expectString,
      parentPath: path,
    ),
    apiType: AcpJson.readRequired<LlmProtocol>(
      map,
      'apiType',
      LlmProtocol.fromJson,
      parentPath: path,
    ),
    baseUrl: AcpJson.readRequired<String>(
      map,
      'baseUrl',
      AcpJson.expectString,
      parentPath: path,
    ),
    headers: AcpJson.readOptional<Map<String, String>>(
      map,
      'headers',
      (v, p) => AcpJson.expectMapOf<String>(v, AcpJson.expectString, path: p),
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
    'providerId',
    'apiType',
    'baseUrl',
    'headers',
    '_meta',
  };

  /// Provider ID to configure.
  final ProviderId providerId;

  /// Protocol type for this provider.
  final LlmProtocol apiType;

  /// Base URL for requests sent through this provider.
  final String baseUrl;

  /// Full headers map for this provider.
  /// May include authorization, routing, or other integration-specific headers.
  final Map<String, String>? headers;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'providerId': providerId,
    'apiType': apiType.toJson(),
    'baseUrl': baseUrl,
    if (headers != null) 'headers': headers!,
    if (meta != null) '_meta': meta!,
  };

  SetProviderRequest copyWith({
    ProviderId? providerId,
    LlmProtocol? apiType,
    String? baseUrl,
    Object? headers = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SetProviderRequest(
    providerId: providerId ?? this.providerId,
    apiType: apiType ?? this.apiType,
    baseUrl: baseUrl ?? this.baseUrl,
    headers: identical(headers, acpUnset)
        ? this.headers
        : headers as Map<String, String>?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetProviderRequest &&
          AcpJson.deepEquals(other.providerId, providerId) &&
          AcpJson.deepEquals(other.apiType, apiType) &&
          AcpJson.deepEquals(other.baseUrl, baseUrl) &&
          AcpJson.deepEquals(other.headers, headers) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(providerId),
    AcpJson.deepHash(apiType),
    AcpJson.deepHash(baseUrl),
    AcpJson.deepHash(headers),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SetProviderRequest(providerId: $providerId, apiType: $apiType, baseUrl: $baseUrl, headers: $headers, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Response to `providers/set`.
final class SetProviderResponse {
  const SetProviderResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SetProviderResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SetProviderResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SetProviderResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SetProviderResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SetProviderResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetProviderResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SetProviderResponse(meta: $meta)';
}

/// Request parameters for setting a session configuration option.
sealed class SetSessionConfigOptionRequest {
  const SetSessionConfigOptionRequest();

  /// The ID of the session to set the configuration option for.
  SessionId get sessionId;

  /// The ID of the configuration option to set.
  SessionConfigId get configId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
      case 'boolean':
        return SetSessionConfigOptionRequestBoolean.fromJson(map, path);
      default:
        if (tag == null) {
          try {
            return SetSessionConfigOptionRequestValueId.fromJson(map, path);
          } on AcpFormatException {
            // Try next fallback variant.
          }
        }
        return SetSessionConfigOptionRequestUnknown.fromJson(map, path);
    }
  }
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

/// A `SessionConfigValueId` string value.
///
/// This is the default when `type` is absent on the wire. Unknown `type`
/// values with string payloads also gracefully deserialize into this
/// variant.
final class SetSessionConfigOptionRequestValueId
    extends SetSessionConfigOptionRequest {
  const SetSessionConfigOptionRequestValueId({
    required this.sessionId,
    required this.configId,
    this.meta,
    required this.value,
    this.extra = const <String, Object?>{},
  });

  factory SetSessionConfigOptionRequestValueId.fromJson(
    Object? json, [
    String path = r'$',
  ]) {
    final map = AcpJson.expectMap(json, path);
    return SetSessionConfigOptionRequestValueId(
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
  String? get discriminator => null;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'configId': configId,
    if (meta != null) '_meta': meta!,
    'value': value,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionConfigOptionRequestValueId &&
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
      'SetSessionConfigOptionRequestValueId(sessionId: $sessionId, configId: $configId, meta: $meta, value: $value, extra: $extra)';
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Request parameters for setting a session mode.
final class SetSessionModeRequest {
  const SetSessionModeRequest({
    required this.sessionId,
    required this.modeId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SetSessionModeRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SetSessionModeRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SetSessionModeRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    modeId: AcpJson.readRequired<SessionModeId>(
      map,
      'modeId',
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
    'modeId',
    '_meta',
  };

  /// The ID of the session to set the mode for.
  final SessionId sessionId;

  /// The ID of the mode to set.
  final SessionModeId modeId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'modeId': modeId,
    if (meta != null) '_meta': meta!,
  };

  SetSessionModeRequest copyWith({
    SessionId? sessionId,
    SessionModeId? modeId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SetSessionModeRequest(
    sessionId: sessionId ?? this.sessionId,
    modeId: modeId ?? this.modeId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionModeRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.modeId, modeId) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(modeId),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'SetSessionModeRequest(sessionId: $sessionId, modeId: $modeId, meta: $meta)';
}

/// Response to `session/set_mode` method.
final class SetSessionModeResponse {
  const SetSessionModeResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SetSessionModeResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SetSessionModeResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SetSessionModeResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SetSessionModeResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SetSessionModeResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetSessionModeResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SetSessionModeResponse(meta: $meta)';
}

/// Request parameters for setting the title of a session.
///
/// Only available if the Agent supports the `sessionCapabilities.title` capability.
///
/// The Agent doesn't require the session to be active on this connection.
/// If the session does not exist, the
/// [recommended response](https://agentclientprotocol.com/protocol/v1/draft/error#unknown-sessions)
/// is `-32002` (Resource not found) with `data.sessionId` set to `params.sessionId`.
///
/// The Agent returns success only after storing the title. It SHOULD NOT
/// replace the stored title with one it generates.
///
/// See protocol docs: [Setting a title](https://agentclientprotocol.com/protocol/v1/draft/session-titles#setting-a-title)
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

  /// The new title for the session.
  ///
  /// Required and non-null. The Agent MAY normalize the title before storing it, for
  /// example by trimming whitespace or truncating it. A title the Agent doesn't accept,
  /// including one that is empty after normalization, gets `-32602`.
  final String title;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
/// See protocol docs: [Setting a title](https://agentclientprotocol.com/protocol/v1/draft/session-titles#setting-a-title)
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

  /// The title the Agent stored.
  ///
  /// It differs from the requested title if the Agent normalized it. Clients SHOULD
  /// display this value rather than the one they sent.
  final String title;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Current foreground-work state of a reusable child session.
///
/// Each update is a whole-object snapshot. Idle does not terminate the child.
/// The parent can message it again, transitioning it back to running.
/// Background activity may still emit other session updates while idle.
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

/// Foreground work is not in progress. The parent can give the child more work.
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
///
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

/// Reasons why an agent stops processing a prompt turn.
///
/// See protocol docs: [Stop Reasons](https://agentclientprotocol.com/protocol/v1/draft/prompt-turn#stop-reasons)
extension type const StopReason(String value) {
  factory StopReason.fromJson(Object? json, [String path = r'$']) =>
      StopReason(AcpJson.expectString(json, path));

  /// The turn ended successfully.
  static const StopReason endTurn = StopReason('end_turn');

  /// The turn ended because the agent reached the maximum number of tokens.
  static const StopReason maxTokens = StopReason('max_tokens');

  /// The turn ended because the agent reached the maximum number of allowed
  /// agent requests between user turns.
  static const StopReason maxTurnRequests = StopReason('max_turn_requests');

  /// The turn ended because the agent refused to continue. The user prompt
  /// and everything that comes after it won't be included in the next
  /// prompt, so this should be reflected in the UI.
  static const StopReason refusal = StopReason('refusal');

  /// The turn was cancelled by the client via `session/cancel`.
  ///
  /// This stop reason MUST be returned when the client sends a `session/cancel`
  /// notification, even if the cancellation causes exceptions in underlying operations.
  /// Agents MUST catch these exceptions and return this semantically meaningful
  /// response to confirm successful cancellation.
  static const StopReason cancelled = StopReason('cancelled');

  /// All specification-defined values for [StopReason].
  static const List<StopReason> values = <StopReason>[
    endTurn,
    maxTokens,
    maxTurnRequests,
    refusal,
    cancelled,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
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

  /// Date-time format (ISO 8601).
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

  /// Allowed enum values.
  final List<String> enumField;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    this.pattern,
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
    pattern: AcpJson.readOptional<String>(
      map,
      'pattern',
      AcpJson.expectString,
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
    'pattern',
    'format',
    'default',
    'enum',
    'oneOf',
    '_meta',
  };

  /// Optional title for the property.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no title is provided.
  final String? title;

  /// Human-readable description.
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

  /// Pattern the string must match.
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no pattern constraint.
  final String? pattern;

  /// String format.
  ///
  /// Optional. Omitted and `null` are equivalent and mean there is no format constraint.
  final StringFormat? format;

  /// Default value.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no default value is provided.
  final String? defaultField;

  /// Enum values for untitled single-select enums.
  /// Optional. Omitted and `null` are equivalent and mean no untitled single-select choices are
  /// declared by `enum`.
  final List<String>? enumField;

  /// Titled enum options for titled single-select enums.
  /// Optional. Omitted and `null` are equivalent and mean no titled single-select choices are
  /// declared by `oneOf`.
  final List<EnumOption>? oneOf;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (title != null) 'title': title!,
    if (description != null) 'description': description!,
    if (minLength != null) 'minLength': minLength!,
    if (maxLength != null) 'maxLength': maxLength!,
    if (pattern != null) 'pattern': pattern!,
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
    Object? pattern = acpUnset,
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
    pattern: identical(pattern, acpUnset) ? this.pattern : pattern as String?,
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
          AcpJson.deepEquals(other.pattern, pattern) &&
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
    AcpJson.deepHash(pattern),
    AcpJson.deepHash(format),
    AcpJson.deepHash(defaultField),
    AcpJson.deepHash(enumField),
    AcpJson.deepHash(oneOf),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'StringPropertySchema(title: $title, description: $description, minLength: $minLength, maxLength: $maxLength, pattern: $pattern, format: $format, defaultField: $defaultField, enumField: $enumField, oneOf: $oneOf, meta: $meta)';
}

/// Capability marker for exposing reusable child sessions as restricted ACP sessions.
///
/// Supplying `{}` advertises support for child association and state updates,
/// session-directed messages, and restricted-session semantics. The client
/// must advertise this capability before the agent sends subagent updates or
/// session-directed messages.
final class SubagentCapabilities {
  const SubagentCapabilities({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory SubagentCapabilities.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static SubagentCapabilities _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => SubagentCapabilities(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  SubagentCapabilities copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => SubagentCapabilities(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubagentCapabilities &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'SubagentCapabilities(meta: $meta)';
}

/// Client-initiated session mutations permitted for a specific subagent session.
///
/// A mutation requires an explicit per-child capability. Support for the method
/// on ordinary sessions does not grant support on a child.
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

  /// Permits the client to cancel this child's current work without ending
  /// the session. Omitted or `null` means unsupported. An object (including
  /// `{}`) means supported.
  final SessionCancelCapabilities? cancel;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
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
/// before any live child traffic or live message naming the child as sender
/// or recipient. Parents may message and reuse an announced child across
/// multiple operations.
/// Child events are delivered automatically on the same connection. No child
/// load, resume, or subscription is needed.
///
/// Only the subagent session ID is required. Omitted patch fields keep their
/// previous values. `null` clears them. Clearing capabilities disables child
/// mutations. Clearing state leaves current activity unset/unconfirmed: it does
/// not imply idle, stop work, or create an `unknown` state snapshot. A concrete
/// state replaces the entire previous state object, not the session.
/// The title and description provide the parent's display metadata for the
/// child. They do not replace the content of individual messages or operations.
/// `cwd` and `additionalDirectories` report where the Agent placed the child.
/// While unset, each inherits the immediate parent's effective value.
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
    cwd: AcpJson.readOptional<String>(
      map,
      'cwd',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: false,
    ),
    additionalDirectories: AcpJson.readOptional<List<String>>(
      map,
      'additionalDirectories',
      AcpJson.expectStringList,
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

  /// The parent's human-readable display title for this child. It need not be unique.
  ///
  /// Omitted means unchanged. `null` clears it. If unset, the Client chooses
  /// a fallback presentation.
  final String? title;

  /// The parent's human-readable description of the child's role or purpose.
  ///
  /// Omitted means unchanged. `null` clears it. If unset, the Client chooses
  /// a fallback presentation. This is current display metadata, not the
  /// history of instructions sent to the child.
  final String? description;

  /// Client-initiated session mutations permitted for this subagent session.
  ///
  /// Omitted means unchanged. `null` clears the capability set and disables
  /// child mutations. If never supplied, no session mutations are permitted.
  /// Read-only operations retain their normal protocol semantics and capability
  /// requirements. A concrete object replaces the whole capability set.
  final SubagentSessionCapabilities? capabilities;

  /// Current state snapshot for the child session.
  ///
  /// Omitted means unchanged. `null` clears the current activity without
  /// asserting idle or sending an `unknown` snapshot. A concrete state
  /// replaces the previous state object wholesale. If never supplied, the
  /// current activity is unset/unconfirmed.
  final StateUpdate? state;

  /// The child's working directory. Must be an absolute path.
  ///
  /// Optional and nullable. Omitted means unchanged. `null` clears the
  /// reported value. While unset, the child inherits its immediate parent's
  /// effective working directory. Clients use this value for the child's
  /// root set and as the default terminal working directory.
  final String? cwd;

  /// Additional workspace roots for the child. Each path MUST be absolute.
  ///
  /// Optional and nullable. Omitted means unchanged. `null` clears the
  /// reported value. While unset, the child inherits its immediate parent's
  /// effective additional directories, independently of `cwd`. A concrete
  /// array replaces the whole list. `[]` reports no additional directories.
  /// Clients use these values for the child's root set.
  final List<String>? additionalDirectories;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  /// Omitted means unchanged. `null` removes the metadata.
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
    cwd: identical(cwd, acpUnset) ? this.cwd : cwd as String?,
    additionalDirectories: identical(additionalDirectories, acpUnset)
        ? this.additionalDirectories
        : additionalDirectories as List<String>?,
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
/// `sessionCapabilities.systemPrompt`. Agents that cannot apply it, for example
/// because of an unadvertised mode or an unsupported content block type, MUST
/// return an error instead of creating, loading, or resuming the session.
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
  /// blocks they do not support.
  ///
  /// Clients MUST NOT send an empty array. Agents MAY reject one with
  /// `-32602` without creating, loading, or resuming the session.
  final List<ContentBlock> content;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// How the Agent combines a client-provided system prompt with its own instructions.
///
/// Unknown modes are preserved so they can be stored,
/// proxied, or forwarded. An Agent MUST return an error for a mode it does not
/// support rather than treating it as `append` or `override`.
extension type const SystemPromptMode(String value) {
  factory SystemPromptMode.fromJson(Object? json, [String path = r'$']) =>
      SystemPromptMode(AcpJson.expectString(json, path));

  /// Add the content to the Agent's own instructions rather than replacing them.
  ///
  /// Every Agent that advertises `sessionCapabilities.systemPrompt` supports this mode.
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
  /// `sessionCapabilities.systemPrompt.mode.override`.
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

/// Embed a terminal created with `terminal/create` by its id.
///
/// The terminal MUST be added before calling `terminal/release`.
///
/// See protocol docs: [Terminal](https://agentclientprotocol.com/protocol/v1/draft/terminals)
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

  /// Identifier of the terminal instance to embed in the content stream.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Exit status of a terminal command.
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

  /// The process exit code (may be null if terminated by signal).
  final int? exitCode;

  /// The signal that terminated the process (may be null if exited normally).
  final String? signal;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// Typed identifier used for terminal values on the wire.
typedef TerminalId = String;

/// Request to get the current output and status of a terminal.
final class TerminalOutputRequest {
  const TerminalOutputRequest({
    required this.sessionId,
    required this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalOutputRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalOutputRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalOutputRequest(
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

  /// The session ID for this request.
  final SessionId sessionId;

  /// The ID of the terminal to get output from.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'terminalId': terminalId,
    if (meta != null) '_meta': meta!,
  };

  TerminalOutputRequest copyWith({
    SessionId? sessionId,
    TerminalId? terminalId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalOutputRequest(
    sessionId: sessionId ?? this.sessionId,
    terminalId: terminalId ?? this.terminalId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalOutputRequest &&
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
      'TerminalOutputRequest(sessionId: $sessionId, terminalId: $terminalId, meta: $meta)';
}

/// Response containing the terminal output and exit status.
final class TerminalOutputResponse {
  const TerminalOutputResponse({
    required this.output,
    required this.truncated,
    this.exitStatus,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TerminalOutputResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TerminalOutputResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TerminalOutputResponse(
    output: AcpJson.readRequired<String>(
      map,
      'output',
      AcpJson.expectString,
      parentPath: path,
    ),
    truncated: AcpJson.readRequired<bool>(
      map,
      'truncated',
      AcpJson.expectBool,
      parentPath: path,
    ),
    exitStatus: AcpJson.readOptional<TerminalExitStatus>(
      map,
      'exitStatus',
      TerminalExitStatus.fromJson,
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
    'output',
    'truncated',
    'exitStatus',
    '_meta',
  };

  /// The terminal output captured so far.
  final String output;

  /// Whether the output was truncated due to byte limits.
  final bool truncated;

  /// Exit status if the command has completed.
  final TerminalExitStatus? exitStatus;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'output': output,
    'truncated': truncated,
    if (exitStatus != null) 'exitStatus': exitStatus!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  TerminalOutputResponse copyWith({
    String? output,
    bool? truncated,
    Object? exitStatus = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TerminalOutputResponse(
    output: output ?? this.output,
    truncated: truncated ?? this.truncated,
    exitStatus: identical(exitStatus, acpUnset)
        ? this.exitStatus
        : exitStatus as TerminalExitStatus?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TerminalOutputResponse &&
          AcpJson.deepEquals(other.output, output) &&
          AcpJson.deepEquals(other.truncated, truncated) &&
          AcpJson.deepEquals(other.exitStatus, exitStatus) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(output),
    AcpJson.deepHash(truncated),
    AcpJson.deepHash(exitStatus),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'TerminalOutputResponse(output: $output, truncated: $truncated, exitStatus: $exitStatus, meta: $meta)';
}

/// Text provided to or from an LLM.
final class TextContent {
  const TextContent({
    this.annotations,
    required this.text,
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
    annotations: AcpJson.readOptional<Annotations>(
      map,
      'annotations',
      Annotations.fromJson,
      parentPath: path,
      defaultOnError: true,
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

  static const Set<String> _knownKeys = <String>{
    'annotations',
    'text',
    '_meta',
  };

  /// Optional annotations that help clients decide how to display or route this content.
  final Annotations? annotations;

  /// Text payload carried by this content block.
  final String text;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (annotations != null) 'annotations': annotations!.toJson(),
    'text': text,
    if (meta != null) '_meta': meta!,
  };

  TextContent copyWith({
    Object? annotations = acpUnset,
    String? text,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TextContent(
    annotations: identical(annotations, acpUnset)
        ? this.annotations
        : annotations as Annotations?,
    text: text ?? this.text,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextContent &&
          AcpJson.deepEquals(other.annotations, annotations) &&
          AcpJson.deepEquals(other.text, text) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(annotations),
    AcpJson.deepHash(text),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'TextContent(annotations: $annotations, text: $text, meta: $meta)';
}

/// Text-based resource contents.
final class TextResourceContents {
  const TextResourceContents({
    this.mimeType,
    required this.text,
    required this.uri,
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
    mimeType: AcpJson.readOptional<String>(
      map,
      'mimeType',
      AcpJson.expectString,
      parentPath: path,
      defaultOnError: true,
    ),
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
    'mimeType',
    'text',
    'uri',
    '_meta',
  };

  /// MIME type describing the encoded media payload.
  final String? mimeType;

  /// Text payload carried by this content block.
  final String text;

  /// URI associated with this resource or media payload.
  final String uri;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (mimeType != null) 'mimeType': mimeType!,
    'text': text,
    'uri': uri,
    if (meta != null) '_meta': meta!,
  };

  TextResourceContents copyWith({
    Object? mimeType = acpUnset,
    String? text,
    String? uri,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TextResourceContents(
    mimeType: identical(mimeType, acpUnset)
        ? this.mimeType
        : mimeType as String?,
    text: text ?? this.text,
    uri: uri ?? this.uri,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TextResourceContents &&
          AcpJson.deepEquals(other.mimeType, mimeType) &&
          AcpJson.deepEquals(other.text, text) &&
          AcpJson.deepEquals(other.uri, uri) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(mimeType),
    AcpJson.deepHash(text),
    AcpJson.deepHash(uri),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'TextResourceContents(mimeType: $mimeType, text: $text, uri: $uri, meta: $meta)';
}

/// Items definition for titled multi-select enum properties.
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

  /// Titled enum options.
  final List<EnumOption> anyOf;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// Optional. Omitted and `null` are equivalent and mean no metadata.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Reports the tokens that a completed model call used.
///
/// Each update reports new usage. Agents MUST NOT report the same tokens in more than
/// one update, and MUST NOT include estimates. Agents SHOULD send one update for each
/// model call. An Agent that only knows the combined usage of several calls MAY report
/// them in one update.
///
/// An Agent reports a model call on the session that made it. A child session's calls
/// are sent with the child's `sessionId` and are not repeated on its parent.
///
/// This update is not part of the conversation history. Agents SHOULD NOT send it
/// again when `session/load` replays the conversation.
///
/// Agents MUST only send this update when the Client advertised
/// the `session.tokenUsage` Client capability.
///
/// See the [Token Usage RFD](https://agentclientprotocol.com/rfds/token-usage).
final class TokenUsage {
  const TokenUsage({
    required this.usage,
    this.model,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory TokenUsage.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static TokenUsage _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => TokenUsage(
    usage: AcpJson.readRequired<Usage>(
      map,
      'usage',
      Usage.fromJson,
      parentPath: path,
    ),
    model: AcpJson.readOptional<String>(
      map,
      'model',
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

  static const Set<String> _knownKeys = <String>{'usage', 'model', '_meta'};

  /// The token counts that this update reports.
  final Usage usage;

  /// The model that processed these tokens. An update that has a `model` covers calls
  /// to that model only.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting the
  /// model. Agents SHOULD send it when they know which model processed the tokens.
  ///
  /// Agents SHOULD send the identifier used for the call, such as the provider's model
  /// ID. A display name or an alias is not that identifier. Clients use `model` as a
  /// label and do not parse it.
  final String? model;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'usage': usage.toJson(),
    if (model != null) 'model': model!,
    if (meta != null) '_meta': meta!,
  };

  TokenUsage copyWith({
    Usage? usage,
    Object? model = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => TokenUsage(
    usage: usage ?? this.usage,
    model: identical(model, acpUnset) ? this.model : model as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TokenUsage &&
          AcpJson.deepEquals(other.usage, usage) &&
          AcpJson.deepEquals(other.model, model) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(usage),
    AcpJson.deepHash(model),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() => 'TokenUsage(usage: $usage, model: $model, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Client support for `token_usage` session updates.
///
/// Agents MUST only send `token_usage` to a Client that advertised this capability.
///
/// See the [Token Usage RFD](https://agentclientprotocol.com/rfds/token-usage).
typedef TokenUsageCapabilities = Map<String, Object?>;

/// Represents a tool call that the language model has requested.
///
/// Tool calls are actions that the agent executes on behalf of the language model,
/// such as reading files, executing code, or fetching data from external sources.
///
/// See protocol docs: [Tool Calls](https://agentclientprotocol.com/protocol/v1/draft/tool-calls)
final class ToolCall {
  const ToolCall({
    required this.toolCallId,
    required this.title,
    this.name,
    this.kind,
    this.status,
    this.content,
    this.locations,
    this.rawInput,
    this.rawOutput,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory ToolCall.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static ToolCall _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => ToolCall(
    toolCallId: AcpJson.readRequired<ToolCallId>(
      map,
      'toolCallId',
      AcpJson.expectString,
      parentPath: path,
    ),
    title: AcpJson.readRequired<String>(
      map,
      'title',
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
    'title',
    'name',
    'kind',
    'status',
    'content',
    'locations',
    'rawInput',
    'rawOutput',
    '_meta',
  };

  /// Unique identifier for this tool call within the session.
  final ToolCallId toolCallId;

  /// Human-readable title describing what the tool is doing.
  final String title;

  /// Programmatic name of the tool being invoked.
  ///
  /// This field is optional. Omitting it or sending `null` both mean that no
  /// tool name is available.
  final String? name;

  /// The category of tool being invoked.
  /// Helps clients choose appropriate icons and UI treatment.
  final ToolKind? kind;

  /// Current execution status of the tool call.
  final ToolCallStatus? status;

  /// Content produced by the tool call.
  final List<ToolCallContent>? content;

  /// File locations affected by this tool call.
  /// Enables "follow-along" features in clients.
  final List<ToolCallLocation>? locations;

  /// Raw input parameters sent to the tool.
  final Object? rawInput;

  /// Raw output returned by the tool.
  final Object? rawOutput;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'toolCallId': toolCallId,
    'title': title,
    if (name != null) 'name': name!,
    if (kind != null) 'kind': kind!.toJson(),
    if (status != null) 'status': status!.toJson(),
    if (content != null)
      'content': content!.map<Object?>((item) => item.toJson()).toList(),
    if (locations != null)
      'locations': locations!.map<Object?>((item) => item.toJson()).toList(),
    if (rawInput != null) 'rawInput': rawInput!,
    if (rawOutput != null) 'rawOutput': rawOutput!,
    if (meta != null) '_meta': meta!,
  };

  ToolCall copyWith({
    ToolCallId? toolCallId,
    String? title,
    Object? name = acpUnset,
    Object? kind = acpUnset,
    Object? status = acpUnset,
    Object? content = acpUnset,
    Object? locations = acpUnset,
    Object? rawInput = acpUnset,
    Object? rawOutput = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ToolCall(
    toolCallId: toolCallId ?? this.toolCallId,
    title: title ?? this.title,
    name: identical(name, acpUnset) ? this.name : name as String?,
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
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCall &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.kind, kind) &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.locations, locations) &&
          AcpJson.deepEquals(other.rawInput, rawInput) &&
          AcpJson.deepEquals(other.rawOutput, rawOutput) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(title),
    AcpJson.deepHash(name),
    AcpJson.deepHash(kind),
    AcpJson.deepHash(status),
    AcpJson.deepHash(content),
    AcpJson.deepHash(locations),
    AcpJson.deepHash(rawInput),
    AcpJson.deepHash(rawOutput),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ToolCall(toolCallId: $toolCallId, title: $title, name: $name, kind: $kind, status: $status, content: $content, locations: $locations, rawInput: $rawInput, rawOutput: $rawOutput, meta: $meta)';
}

/// Content produced by a tool call.
///
/// Tool calls can produce different types of content including
/// standard content blocks (text, images) or file diffs.
///
/// See protocol docs: [Content](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#content)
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

/// Embed a terminal created with `terminal/create` by its id.
///
/// The terminal MUST be added before calling `terminal/release`.
///
/// See protocol docs: [Terminal](https://agentclientprotocol.com/protocol/v1/draft/terminals)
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
///
/// Agents send it only when the Client advertised the `subagents` Client
/// capability.
///
/// See protocol docs: [Sessions](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#sessions)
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

/// Unique identifier for a tool call within a session.
typedef ToolCallId = String;

/// A file location being accessed or modified by a tool.
///
/// Enables clients to implement "follow-along" features that track
/// which files the agent is working with in real-time.
///
/// See protocol docs: [Following the Agent](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#following-the-agent)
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
    path: AcpJson.readRequired<String>(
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
  final String path;

  /// Optional 1-based line number within the file.
  final int? line;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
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
    String? path,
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

/// Execution status of a tool call.
///
/// Tool calls progress through different statuses during their lifecycle.
///
/// See protocol docs: [Status](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#status)
extension type const ToolCallStatus(String value) {
  factory ToolCallStatus.fromJson(Object? json, [String path = r'$']) =>
      ToolCallStatus(AcpJson.expectString(json, path));

  /// The tool call hasn't started running yet because the input is either
  /// streaming or we're awaiting approval.
  static const ToolCallStatus pending = ToolCallStatus('pending');

  /// The tool call is currently running.
  static const ToolCallStatus inProgress = ToolCallStatus('in_progress');

  /// The tool call completed successfully.
  static const ToolCallStatus completed = ToolCallStatus('completed');

  /// The tool call failed with an error.
  static const ToolCallStatus failed = ToolCallStatus('failed');

  /// All specification-defined values for [ToolCallStatus].
  static const List<ToolCallStatus> values = <ToolCallStatus>[
    pending,
    inProgress,
    completed,
    failed,
  ];

  /// Whether this value is one of the specification-defined constants.
  bool get isKnown => values.contains(this);

  String toJson() => value;
}

/// An update to an existing tool call.
///
/// Used to report progress and results as tools execute. All fields except
/// the tool call ID are optional - only changed fields need to be included.
///
/// See protocol docs: [Updating](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#updating)
final class ToolCallUpdate {
  const ToolCallUpdate({
    required this.toolCallId,
    this.kind,
    this.status,
    this.title,
    this.name,
    this.content,
    this.locations,
    this.rawInput,
    this.rawOutput,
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
    title: AcpJson.readOptional<String>(
      map,
      'title',
      AcpJson.expectString,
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
    'kind',
    'status',
    'title',
    'name',
    'content',
    'locations',
    'rawInput',
    'rawOutput',
    '_meta',
  };

  /// The ID of the tool call being updated.
  final ToolCallId toolCallId;

  /// Update the tool kind.
  final ToolKind? kind;

  /// Update the execution status.
  final ToolCallStatus? status;

  /// Update the human-readable title.
  final String? title;

  /// Update the programmatic name of the tool being invoked.
  ///
  /// This field is optional. Omitting it or sending `null` both mean that
  /// the existing name is left unchanged.
  final String? name;

  /// Replace the content collection.
  final List<ToolCallContent>? content;

  /// Replace the locations collection.
  final List<ToolCallLocation>? locations;

  /// Update the raw input.
  final Object? rawInput;

  /// Update the raw output.
  final Object? rawOutput;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'toolCallId': toolCallId,
    if (kind != null) 'kind': kind!.toJson(),
    if (status != null) 'status': status!.toJson(),
    if (title != null) 'title': title!,
    if (name != null) 'name': name!,
    if (content != null)
      'content': content!.map<Object?>((item) => item.toJson()).toList(),
    if (locations != null)
      'locations': locations!.map<Object?>((item) => item.toJson()).toList(),
    if (rawInput != null) 'rawInput': rawInput!,
    if (rawOutput != null) 'rawOutput': rawOutput!,
    if (meta != null) '_meta': meta!,
  };

  ToolCallUpdate copyWith({
    ToolCallId? toolCallId,
    Object? kind = acpUnset,
    Object? status = acpUnset,
    Object? title = acpUnset,
    Object? name = acpUnset,
    Object? content = acpUnset,
    Object? locations = acpUnset,
    Object? rawInput = acpUnset,
    Object? rawOutput = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => ToolCallUpdate(
    toolCallId: toolCallId ?? this.toolCallId,
    kind: identical(kind, acpUnset) ? this.kind : kind as ToolKind?,
    status: identical(status, acpUnset)
        ? this.status
        : status as ToolCallStatus?,
    title: identical(title, acpUnset) ? this.title : title as String?,
    name: identical(name, acpUnset) ? this.name : name as String?,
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
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ToolCallUpdate &&
          AcpJson.deepEquals(other.toolCallId, toolCallId) &&
          AcpJson.deepEquals(other.kind, kind) &&
          AcpJson.deepEquals(other.status, status) &&
          AcpJson.deepEquals(other.title, title) &&
          AcpJson.deepEquals(other.name, name) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.locations, locations) &&
          AcpJson.deepEquals(other.rawInput, rawInput) &&
          AcpJson.deepEquals(other.rawOutput, rawOutput) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(toolCallId),
    AcpJson.deepHash(kind),
    AcpJson.deepHash(status),
    AcpJson.deepHash(title),
    AcpJson.deepHash(name),
    AcpJson.deepHash(content),
    AcpJson.deepHash(locations),
    AcpJson.deepHash(rawInput),
    AcpJson.deepHash(rawOutput),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'ToolCallUpdate(toolCallId: $toolCallId, kind: $kind, status: $status, title: $title, name: $name, content: $content, locations: $locations, rawInput: $rawInput, rawOutput: $rawOutput, meta: $meta)';
}

/// Categories of tools that can be invoked.
///
/// Tool kinds help clients choose appropriate icons and optimize how they
/// display tool execution progress.
///
/// See protocol docs: [Creating](https://agentclientprotocol.com/protocol/v1/draft/tool-calls#creating)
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

  /// Switching the current session mode.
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

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Request parameters for unarchiving a session.
///
/// Only available if the Agent supports the `sessionCapabilities.archive` capability.
///
/// Unarchiving returns the session to default `session/list` results with the same ID and
/// saved history. It never loads or resumes the session. Clients that want to continue an
/// archived session SHOULD unarchive it before calling `session/load` or `session/resume`.
/// Unarchiving a session that is not archived succeeds. A session that does not exist
/// gets `-32002`.
final class UnarchiveSessionRequest {
  const UnarchiveSessionRequest({
    required this.sessionId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory UnarchiveSessionRequest.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static UnarchiveSessionRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UnarchiveSessionRequest(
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

  /// The ID of the session to unarchive.
  final SessionId sessionId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    if (meta != null) '_meta': meta!,
  };

  UnarchiveSessionRequest copyWith({
    SessionId? sessionId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UnarchiveSessionRequest(
    sessionId: sessionId ?? this.sessionId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnarchiveSessionRequest &&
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
      'UnarchiveSessionRequest(sessionId: $sessionId, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Response from unarchiving a session.
final class UnarchiveSessionResponse {
  const UnarchiveSessionResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory UnarchiveSessionResponse.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static UnarchiveSessionResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UnarchiveSessionResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  UnarchiveSessionResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UnarchiveSessionResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnarchiveSessionResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'UnarchiveSessionResponse(meta: $meta)';
}

/// The Agent cannot currently determine foreground activity.
///
/// Report this when activity becomes unobservable, not merely because the child
/// has been quiet. The Client MUST stop presenting the previous state as confirmed
/// current activity, but may retain it as last known. A later state replaces this
/// snapshot normally.
///
/// This is not a task outcome or session closure. It does not cancel work, resolve
/// pending requests, or revoke capabilities. If a control is no longer available,
/// the Agent updates the capabilities explicitly. Unfinished tool calls and
/// terminals stay as last reported. The Agent does not invent a final status
/// for them, and Clients do not present them as confirmed live activity.
final class UnknownStateUpdate {
  const UnknownStateUpdate({this.meta, this.extra = const <String, Object?>{}});

  factory UnknownStateUpdate.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static UnknownStateUpdate _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UnknownStateUpdate(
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

  /// The _meta property is reserved by ACP for additional metadata.
  /// Implementations MUST NOT make assumptions about values at these keys.
  /// Optional. Omitted and `null` mean no metadata for this state snapshot.
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  UnknownStateUpdate copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UnknownStateUpdate(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnknownStateUpdate &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'UnknownStateUpdate(meta: $meta)';
}

/// All text that was typed after the command name is provided as input.
final class UnstructuredCommandInput {
  const UnstructuredCommandInput({
    required this.hint,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory UnstructuredCommandInput.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static UnstructuredCommandInput _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => UnstructuredCommandInput(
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

  /// A hint to display when the input hasn't been provided yet
  final String hint;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'hint': hint,
    if (meta != null) '_meta': meta!,
  };

  UnstructuredCommandInput copyWith({
    String? hint,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UnstructuredCommandInput(
    hint: hint ?? this.hint,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnstructuredCommandInput &&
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
  String toString() => 'UnstructuredCommandInput(hint: $hint, meta: $meta)';
}

/// **UNSTABLE**
///
/// This capability is not part of the spec yet, and may be removed or changed at any point.
///
/// Token counts.
///
/// `totalTokens` is the only required count. Every other count is a part of a larger
/// one. `inputTokens` and `outputTokens` are parts of `totalTokens`, the two cache
/// counts are parts of `inputTokens`, and `thoughtTokens` is a part of `outputTokens`.
/// A count includes its parts whether or not the Agent sends them.
///
/// Tokens of every kind count toward these fields, including image and audio tokens.
///
/// See the [Token Usage RFD](https://agentclientprotocol.com/rfds/token-usage).
final class Usage {
  const Usage({
    required this.totalTokens,
    this.inputTokens,
    this.outputTokens,
    this.thoughtTokens,
    this.cachedReadTokens,
    this.cachedWriteTokens,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory Usage.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static Usage _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => Usage(
    totalTokens: AcpJson.readRequired<int>(
      map,
      'totalTokens',
      AcpJson.expectInt,
      parentPath: path,
    ),
    inputTokens: AcpJson.readOptional<int>(
      map,
      'inputTokens',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    outputTokens: AcpJson.readOptional<int>(
      map,
      'outputTokens',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    thoughtTokens: AcpJson.readOptional<int>(
      map,
      'thoughtTokens',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    cachedReadTokens: AcpJson.readOptional<int>(
      map,
      'cachedReadTokens',
      AcpJson.expectInt,
      parentPath: path,
      defaultOnError: true,
    ),
    cachedWriteTokens: AcpJson.readOptional<int>(
      map,
      'cachedWriteTokens',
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
    'totalTokens',
    'inputTokens',
    'outputTokens',
    'thoughtTokens',
    'cachedReadTokens',
    'cachedWriteTokens',
    '_meta',
  };

  /// All tokens processed: input plus output.
  ///
  /// Required and non-null. An Agent that sends both `inputTokens` and `outputTokens`
  /// MUST send a `totalTokens` equal to their sum.
  final int totalTokens;

  /// All input tokens, including cached input. Part of `totalTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  /// Agents SHOULD send it when they know it.
  final int? inputTokens;

  /// All generated tokens, including reasoning. Part of `totalTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  /// Agents SHOULD send it when they know it.
  final int? outputTokens;

  /// Output tokens spent on thoughts or reasoning. Part of `outputTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  final int? thoughtTokens;

  /// Input tokens read from the prompt cache. Part of `inputTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  final int? cachedReadTokens;

  /// Input tokens written to the prompt cache. Part of `inputTokens`.
  ///
  /// Optional. Omitted and `null` are equivalent and mean the Agent is not reporting this count.
  final int? cachedWriteTokens;

  /// The _meta property is reserved by ACP to allow Clients and Agents to attach additional
  /// metadata to their interactions. Omitted and `null` are equivalent and mean no metadata.
  /// Implementations MUST NOT assign meaning to keys they do not recognize.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'totalTokens': totalTokens,
    if (inputTokens != null) 'inputTokens': inputTokens!,
    if (outputTokens != null) 'outputTokens': outputTokens!,
    if (thoughtTokens != null) 'thoughtTokens': thoughtTokens!,
    if (cachedReadTokens != null) 'cachedReadTokens': cachedReadTokens!,
    if (cachedWriteTokens != null) 'cachedWriteTokens': cachedWriteTokens!,
    if (meta != null) '_meta': meta!,
  };

  Usage copyWith({
    int? totalTokens,
    Object? inputTokens = acpUnset,
    Object? outputTokens = acpUnset,
    Object? thoughtTokens = acpUnset,
    Object? cachedReadTokens = acpUnset,
    Object? cachedWriteTokens = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => Usage(
    totalTokens: totalTokens ?? this.totalTokens,
    inputTokens: identical(inputTokens, acpUnset)
        ? this.inputTokens
        : inputTokens as int?,
    outputTokens: identical(outputTokens, acpUnset)
        ? this.outputTokens
        : outputTokens as int?,
    thoughtTokens: identical(thoughtTokens, acpUnset)
        ? this.thoughtTokens
        : thoughtTokens as int?,
    cachedReadTokens: identical(cachedReadTokens, acpUnset)
        ? this.cachedReadTokens
        : cachedReadTokens as int?,
    cachedWriteTokens: identical(cachedWriteTokens, acpUnset)
        ? this.cachedWriteTokens
        : cachedWriteTokens as int?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Usage &&
          AcpJson.deepEquals(other.totalTokens, totalTokens) &&
          AcpJson.deepEquals(other.inputTokens, inputTokens) &&
          AcpJson.deepEquals(other.outputTokens, outputTokens) &&
          AcpJson.deepEquals(other.thoughtTokens, thoughtTokens) &&
          AcpJson.deepEquals(other.cachedReadTokens, cachedReadTokens) &&
          AcpJson.deepEquals(other.cachedWriteTokens, cachedWriteTokens) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(totalTokens),
    AcpJson.deepHash(inputTokens),
    AcpJson.deepHash(outputTokens),
    AcpJson.deepHash(thoughtTokens),
    AcpJson.deepHash(cachedReadTokens),
    AcpJson.deepHash(cachedWriteTokens),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'Usage(totalTokens: $totalTokens, inputTokens: $inputTokens, outputTokens: $outputTokens, thoughtTokens: $thoughtTokens, cachedReadTokens: $cachedReadTokens, cachedWriteTokens: $cachedWriteTokens, meta: $meta)';
}

/// Context window and cost update for a session.
final class UsageUpdate {
  const UsageUpdate({
    required this.used,
    required this.size,
    this.cost,
    this.cumulativeUsage,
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
    used: AcpJson.readRequired<int>(
      map,
      'used',
      AcpJson.expectInt,
      parentPath: path,
    ),
    size: AcpJson.readRequired<int>(
      map,
      'size',
      AcpJson.expectInt,
      parentPath: path,
    ),
    cost: AcpJson.readOptional<Cost>(
      map,
      'cost',
      Cost.fromJson,
      parentPath: path,
      defaultOnError: true,
    ),
    cumulativeUsage: AcpJson.readOptional<CumulativeUsage>(
      map,
      'cumulativeUsage',
      CumulativeUsage.fromJson,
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
    'cumulativeUsage',
    '_meta',
  };

  /// Tokens currently in context.
  final int used;

  /// Total context window size in tokens.
  final int size;

  /// Cumulative session cost (optional).
  final Cost? cost;

  /// **UNSTABLE**
  ///
  /// This capability is not part of the spec yet, and may be removed or changed at any point.
  ///
  /// Running total of tokens for the session and its subagents.
  ///
  /// Omitted leaves the last reported total unchanged. `null` clears it. A value replaces it
  /// as a whole.
  final CumulativeUsage? cumulativeUsage;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'used': used,
    'size': size,
    if (cost != null) 'cost': cost!.toJson(),
    if (cumulativeUsage != null) 'cumulativeUsage': cumulativeUsage!.toJson(),
    if (meta != null) '_meta': meta!,
  };

  UsageUpdate copyWith({
    int? used,
    int? size,
    Object? cost = acpUnset,
    Object? cumulativeUsage = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => UsageUpdate(
    used: used ?? this.used,
    size: size ?? this.size,
    cost: identical(cost, acpUnset) ? this.cost : cost as Cost?,
    cumulativeUsage: identical(cumulativeUsage, acpUnset)
        ? this.cumulativeUsage
        : cumulativeUsage as CumulativeUsage?,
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
          AcpJson.deepEquals(other.cumulativeUsage, cumulativeUsage) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(used),
    AcpJson.deepHash(size),
    AcpJson.deepHash(cost),
    AcpJson.deepHash(cumulativeUsage),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'UsageUpdate(used: $used, size: $size, cost: $cost, cumulativeUsage: $cumulativeUsage, meta: $meta)';
}

/// Request to wait for a terminal command to exit.
final class WaitForTerminalExitRequest {
  const WaitForTerminalExitRequest({
    required this.sessionId,
    required this.terminalId,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory WaitForTerminalExitRequest.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static WaitForTerminalExitRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => WaitForTerminalExitRequest(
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

  /// The session ID for this request.
  final SessionId sessionId;

  /// The ID of the terminal to wait for.
  final TerminalId terminalId;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'terminalId': terminalId,
    if (meta != null) '_meta': meta!,
  };

  WaitForTerminalExitRequest copyWith({
    SessionId? sessionId,
    TerminalId? terminalId,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => WaitForTerminalExitRequest(
    sessionId: sessionId ?? this.sessionId,
    terminalId: terminalId ?? this.terminalId,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaitForTerminalExitRequest &&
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
      'WaitForTerminalExitRequest(sessionId: $sessionId, terminalId: $terminalId, meta: $meta)';
}

/// Response containing the exit status of a terminal command.
final class WaitForTerminalExitResponse {
  const WaitForTerminalExitResponse({
    this.exitCode,
    this.signal,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory WaitForTerminalExitResponse.fromJson(
    Object? json, [
    String path = r'$',
  ]) => _fromMap(AcpJson.expectMap(json, path), path);

  static WaitForTerminalExitResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => WaitForTerminalExitResponse(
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

  /// The process exit code (may be null if terminated by signal).
  final int? exitCode;

  /// The signal that terminated the process (may be null if exited normally).
  final String? signal;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (exitCode != null) 'exitCode': exitCode!,
    if (signal != null) 'signal': signal!,
    if (meta != null) '_meta': meta!,
  };

  WaitForTerminalExitResponse copyWith({
    Object? exitCode = acpUnset,
    Object? signal = acpUnset,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => WaitForTerminalExitResponse(
    exitCode: identical(exitCode, acpUnset) ? this.exitCode : exitCode as int?,
    signal: identical(signal, acpUnset) ? this.signal : signal as String?,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaitForTerminalExitResponse &&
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
      'WaitForTerminalExitResponse(exitCode: $exitCode, signal: $signal, meta: $meta)';
}

/// Request to write content to a text file.
///
/// Only available if the client supports the `fs.writeTextFile` capability.
final class WriteTextFileRequest {
  const WriteTextFileRequest({
    required this.sessionId,
    required this.path,
    required this.content,
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory WriteTextFileRequest.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static WriteTextFileRequest _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => WriteTextFileRequest(
    sessionId: AcpJson.readRequired<SessionId>(
      map,
      'sessionId',
      AcpJson.expectString,
      parentPath: path,
    ),
    path: AcpJson.readRequired<String>(
      map,
      'path',
      AcpJson.expectString,
      parentPath: path,
    ),
    content: AcpJson.readRequired<String>(
      map,
      'content',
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
    'path',
    'content',
    '_meta',
  };

  /// The session ID for this request.
  final SessionId sessionId;

  /// Absolute path to the file to write.
  final String path;

  /// The text content to write to the file.
  final String content;

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    'sessionId': sessionId,
    'path': path,
    'content': content,
    if (meta != null) '_meta': meta!,
  };

  WriteTextFileRequest copyWith({
    SessionId? sessionId,
    String? path,
    String? content,
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => WriteTextFileRequest(
    sessionId: sessionId ?? this.sessionId,
    path: path ?? this.path,
    content: content ?? this.content,
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WriteTextFileRequest &&
          AcpJson.deepEquals(other.sessionId, sessionId) &&
          AcpJson.deepEquals(other.path, path) &&
          AcpJson.deepEquals(other.content, content) &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode => Object.hash(
    AcpJson.deepHash(sessionId),
    AcpJson.deepHash(path),
    AcpJson.deepHash(content),
    AcpJson.deepHash(meta),
    AcpJson.deepHash(extra),
  );

  @override
  String toString() =>
      'WriteTextFileRequest(sessionId: $sessionId, path: $path, content: $content, meta: $meta)';
}

/// Response to `fs/write_text_file`
final class WriteTextFileResponse {
  const WriteTextFileResponse({
    this.meta,
    this.extra = const <String, Object?>{},
  });

  factory WriteTextFileResponse.fromJson(Object? json, [String path = r'$']) =>
      _fromMap(AcpJson.expectMap(json, path), path);

  static WriteTextFileResponse _fromMap(
    Map<String, Object?> map,
    String path, [
    Set<String> extraIgnore = const <String>{},
  ]) => WriteTextFileResponse(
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

  /// The _meta property is reserved by ACP to allow clients and agents to attach additional
  /// metadata to their interactions. Implementations MUST NOT make assumptions about values at
  /// these keys.
  ///
  /// See protocol docs: [Extensibility](https://agentclientprotocol.com/protocol/v1/draft/extensibility)
  final Map<String, Object?>? meta;

  /// Unrecognized JSON properties preserved for forward compatibility.
  final Map<String, Object?> extra;

  Map<String, Object?> toJson() => <String, Object?>{
    if (extra.isNotEmpty) ...extra,
    if (meta != null) '_meta': meta!,
  };

  WriteTextFileResponse copyWith({
    Object? meta = acpUnset,
    Map<String, Object?>? extra,
  }) => WriteTextFileResponse(
    meta: identical(meta, acpUnset) ? this.meta : meta as Map<String, Object?>?,
    extra: extra ?? this.extra,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WriteTextFileResponse &&
          AcpJson.deepEquals(other.meta, meta) &&
          AcpJson.deepEquals(other.extra, extra));

  @override
  int get hashCode =>
      Object.hash(AcpJson.deepHash(meta), AcpJson.deepHash(extra));

  @override
  String toString() => 'WriteTextFileResponse(meta: $meta)';
}
