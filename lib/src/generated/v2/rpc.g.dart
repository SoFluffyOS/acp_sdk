// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source: agentclientprotocol/agent-client-protocol @ schema-v2.0.0-beta.8 (stable)
// ignore_for_file: lines_longer_than_80_chars, unused_import

library;

import 'dart:async';

import '../../runtime/connection.dart';
import '../../runtime/exceptions.dart';
import '../../runtime/json_utils.dart';
import 'schema.g.dart';

/// Metadata describing the generated ACP schema track.
abstract final class AcpTrackInfo {
  static const String trackId = 'v2';
  static const String schemaTag = 'schema-v2.0.0-beta.8';
  static const String channel = 'stable';
  static const int protocolVersion = 2;
}

/// Wire method name constants for [AcpAgentMethods].
abstract final class AcpAgentMethods {
  static const String initialize = 'initialize';
  static const String authLogin = 'auth/login';
  static const String sessionNew = 'session/new';
  static const String sessionSetConfigOption = 'session/set_config_option';
  static const String sessionPrompt = 'session/prompt';
  static const String sessionCancel = 'session/cancel';
  static const String sessionList = 'session/list';
  static const String sessionDelete = 'session/delete';
  static const String sessionOptions = 'session/options';
  static const String sessionSetTitle = 'session/set_title';
  static const String sessionResume = 'session/resume';
  static const String sessionClose = 'session/close';
  static const String toolCallCancel = 'tool_call/cancel';
  static const String terminalCancel = 'terminal/cancel';
  static const String authLogout = 'auth/logout';
  static const String authStatus = 'auth/status';
}

/// Wire method name constants for [AcpClientMethods].
abstract final class AcpClientMethods {
  static const String sessionRequestPermission = 'session/request_permission';
  static const String sessionUpdate = 'session/update';
  static const String elicitationCreate = 'elicitation/create';
  static const String elicitationComplete = 'elicitation/complete';
  static const String authStatusUpdate = 'auth/status_update';
}

/// Wire method name constants for [AcpProtocolMethods].
abstract final class AcpProtocolMethods {
  static const String cancelRequest = '\$/cancel_request';
}

/// Strongly-typed client for invoking ACP Agent requests and notifications over an [AcpConnection].
final class AcpAgentClient {
  const AcpAgentClient(this.connection);

  /// Underlying bidirectional JSON-RPC 2.0 connection.
  final AcpConnection connection;

  /// Sends `auth/login` request.
  Future<LoginAuthResponse> authLogin(
    LoginAuthRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<LoginAuthResponse>(
    'auth/login',
    params.toJson(),
    (raw) => LoginAuthResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `auth/logout` request.
  Future<LogoutAuthResponse> authLogout(
    LogoutAuthRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<LogoutAuthResponse>(
    'auth/logout',
    params.toJson(),
    (raw) => LogoutAuthResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `auth/status` request.
  Future<AuthStatusResponse> authStatus(
    AuthStatusRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<AuthStatusResponse>(
    'auth/status',
    params.toJson(),
    (raw) => AuthStatusResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `initialize` request.
  Future<InitializeResponse> initialize(
    InitializeRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<InitializeResponse>(
    'initialize',
    params.toJson(),
    (raw) => InitializeResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/cancel` notification.
  Future<void> sessionCancel(CancelSessionNotification params) =>
      connection.sendNotification('session/cancel', params.toJson());

  /// Sends `session/close` request.
  Future<CloseSessionResponse> sessionClose(
    CloseSessionRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<CloseSessionResponse>(
    'session/close',
    params.toJson(),
    (raw) => CloseSessionResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/delete` request.
  Future<DeleteSessionResponse> sessionDelete(
    DeleteSessionRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<DeleteSessionResponse>(
    'session/delete',
    params.toJson(),
    (raw) => DeleteSessionResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/list` request.
  Future<ListSessionsResponse> sessionList(
    ListSessionsRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<ListSessionsResponse>(
    'session/list',
    params.toJson(),
    (raw) => ListSessionsResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/new` request.
  Future<NewSessionResponse> sessionNew(
    NewSessionRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<NewSessionResponse>(
    'session/new',
    params.toJson(),
    (raw) => NewSessionResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/options` request.
  Future<SessionOptionsResponse> sessionOptions(
    SessionOptionsRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<SessionOptionsResponse>(
    'session/options',
    params.toJson(),
    (raw) => SessionOptionsResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/prompt` request.
  Future<PromptResponse> sessionPrompt(
    PromptRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<PromptResponse>(
    'session/prompt',
    params.toJson(),
    (raw) => PromptResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/resume` request.
  Future<ResumeSessionResponse> sessionResume(
    ResumeSessionRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<ResumeSessionResponse>(
    'session/resume',
    params.toJson(),
    (raw) => ResumeSessionResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/set_config_option` request.
  Future<SetSessionConfigOptionResponse> sessionSetConfigOption(
    SetSessionConfigOptionRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<SetSessionConfigOptionResponse>(
    'session/set_config_option',
    params.toJson(),
    (raw) => SetSessionConfigOptionResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/set_title` request.
  Future<SetSessionTitleResponse> sessionSetTitle(
    SetSessionTitleRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<SetSessionTitleResponse>(
    'session/set_title',
    params.toJson(),
    (raw) => SetSessionTitleResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `terminal/cancel` request.
  Future<CancelTerminalResponse> terminalCancel(
    CancelTerminalRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<CancelTerminalResponse>(
    'terminal/cancel',
    params.toJson(),
    (raw) => CancelTerminalResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `tool_call/cancel` request.
  Future<CancelToolCallResponse> toolCallCancel(
    CancelToolCallRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<CancelToolCallResponse>(
    'tool_call/cancel',
    params.toJson(),
    (raw) => CancelToolCallResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );
}

/// Strongly-typed peer used by an Agent to invoke ACP Client requests and notifications over an [AcpConnection].
final class AcpClientPeer {
  const AcpClientPeer(this.connection);

  /// Underlying bidirectional JSON-RPC 2.0 connection.
  final AcpConnection connection;

  /// Sends `auth/status_update` notification.
  Future<void> authStatusUpdate(AuthStatusUpdateNotification params) =>
      connection.sendNotification('auth/status_update', params.toJson());

  /// Sends `elicitation/complete` notification.
  Future<void> elicitationComplete(CompleteElicitationNotification params) =>
      connection.sendNotification('elicitation/complete', params.toJson());

  /// Sends `elicitation/create` request.
  Future<CreateElicitationResponse> elicitationCreate(
    CreateElicitationRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<CreateElicitationResponse>(
    'elicitation/create',
    params.toJson(),
    (raw) => CreateElicitationResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/request_permission` request.
  Future<RequestPermissionResponse> sessionRequestPermission(
    RequestPermissionRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<RequestPermissionResponse>(
    'session/request_permission',
    params.toJson(),
    (raw) => RequestPermissionResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/update` notification.
  Future<void> sessionUpdate(UpdateSessionNotification params) =>
      connection.sendNotification('session/update', params.toJson());
}

/// Base handler for implementing an ACP Agent.
///
/// Every method has a safe default implementation (returning JSON-RPC `-32601 Method not found` for requests, or no-op for notifications) so future upstream schema additions never break existing subclasses.
abstract mixin class AcpAgentHandler {
  /// Handles incoming `auth/login` request.
  FutureOr<LoginAuthResponse> authLogin(
    LoginAuthRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('auth/login');

  /// Handles incoming `auth/logout` request.
  FutureOr<LogoutAuthResponse> authLogout(
    LogoutAuthRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('auth/logout');

  /// Handles incoming `auth/status` request.
  FutureOr<AuthStatusResponse> authStatus(
    AuthStatusRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('auth/status');

  /// Handles incoming `initialize` request.
  FutureOr<InitializeResponse> initialize(
    InitializeRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('initialize');

  /// Handles incoming `session/cancel` notification.
  FutureOr<void> sessionCancel(CancelSessionNotification params) {}

  /// Handles incoming `session/close` request.
  FutureOr<CloseSessionResponse> sessionClose(
    CloseSessionRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/close');

  /// Handles incoming `session/delete` request.
  FutureOr<DeleteSessionResponse> sessionDelete(
    DeleteSessionRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/delete');

  /// Handles incoming `session/list` request.
  FutureOr<ListSessionsResponse> sessionList(
    ListSessionsRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/list');

  /// Handles incoming `session/new` request.
  FutureOr<NewSessionResponse> sessionNew(
    NewSessionRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/new');

  /// Handles incoming `session/options` request.
  FutureOr<SessionOptionsResponse> sessionOptions(
    SessionOptionsRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/options');

  /// Handles incoming `session/prompt` request.
  FutureOr<PromptResponse> sessionPrompt(
    PromptRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/prompt');

  /// Handles incoming `session/resume` request.
  FutureOr<ResumeSessionResponse> sessionResume(
    ResumeSessionRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/resume');

  /// Handles incoming `session/set_config_option` request.
  FutureOr<SetSessionConfigOptionResponse> sessionSetConfigOption(
    SetSessionConfigOptionRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/set_config_option');

  /// Handles incoming `session/set_title` request.
  FutureOr<SetSessionTitleResponse> sessionSetTitle(
    SetSessionTitleRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/set_title');

  /// Handles incoming `terminal/cancel` request.
  FutureOr<CancelTerminalResponse> terminalCancel(
    CancelTerminalRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('terminal/cancel');

  /// Handles incoming `tool_call/cancel` request.
  FutureOr<CancelToolCallResponse> toolCallCancel(
    CancelToolCallRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('tool_call/cancel');
}

/// Registers all typed request and notification handlers from [handler] on [connection].
void registerAgentHandler(AcpConnection connection, AcpAgentHandler handler) {
  connection.onRequest('auth/login', (raw, ctx) async {
    final req = LoginAuthRequest.fromJson(raw, r'$.params');
    final response = await handler.authLogin(req, ctx);
    return response.toJson();
  });
  connection.onRequest('auth/logout', (raw, ctx) async {
    final req = LogoutAuthRequest.fromJson(raw, r'$.params');
    final response = await handler.authLogout(req, ctx);
    return response.toJson();
  });
  connection.onRequest('auth/status', (raw, ctx) async {
    final req = AuthStatusRequest.fromJson(raw, r'$.params');
    final response = await handler.authStatus(req, ctx);
    return response.toJson();
  });
  connection.onRequest('initialize', (raw, ctx) async {
    final req = InitializeRequest.fromJson(raw, r'$.params');
    final response = await handler.initialize(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/close', (raw, ctx) async {
    final req = CloseSessionRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionClose(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/delete', (raw, ctx) async {
    final req = DeleteSessionRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionDelete(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/list', (raw, ctx) async {
    final req = ListSessionsRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionList(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/new', (raw, ctx) async {
    final req = NewSessionRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionNew(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/options', (raw, ctx) async {
    final req = SessionOptionsRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionOptions(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/prompt', (raw, ctx) async {
    final req = PromptRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionPrompt(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/resume', (raw, ctx) async {
    final req = ResumeSessionRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionResume(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/set_config_option', (raw, ctx) async {
    final req = SetSessionConfigOptionRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionSetConfigOption(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/set_title', (raw, ctx) async {
    final req = SetSessionTitleRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionSetTitle(req, ctx);
    return response.toJson();
  });
  connection.onRequest('terminal/cancel', (raw, ctx) async {
    final req = CancelTerminalRequest.fromJson(raw, r'$.params');
    final response = await handler.terminalCancel(req, ctx);
    return response.toJson();
  });
  connection.onRequest('tool_call/cancel', (raw, ctx) async {
    final req = CancelToolCallRequest.fromJson(raw, r'$.params');
    final response = await handler.toolCallCancel(req, ctx);
    return response.toJson();
  });
  connection.onNotification('session/cancel', (raw) async {
    final notif = CancelSessionNotification.fromJson(raw, r'$.params');
    await handler.sessionCancel(notif);
  });
}

/// Base handler for implementing an ACP Client.
///
/// Every method has a safe default implementation (returning JSON-RPC `-32601 Method not found` for requests, or no-op for notifications) so future upstream schema additions never break existing subclasses.
abstract mixin class AcpClientHandler {
  /// Handles incoming `auth/status_update` notification.
  FutureOr<void> authStatusUpdate(AuthStatusUpdateNotification params) {}

  /// Handles incoming `elicitation/complete` notification.
  FutureOr<void> elicitationComplete(CompleteElicitationNotification params) {}

  /// Handles incoming `elicitation/create` request.
  FutureOr<CreateElicitationResponse> elicitationCreate(
    CreateElicitationRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('elicitation/create');

  /// Handles incoming `session/request_permission` request.
  FutureOr<RequestPermissionResponse> sessionRequestPermission(
    RequestPermissionRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/request_permission');

  /// Handles incoming `session/update` notification.
  FutureOr<void> sessionUpdate(UpdateSessionNotification params) {}
}

/// Registers all typed request and notification handlers from [handler] on [connection].
void registerClientHandler(AcpConnection connection, AcpClientHandler handler) {
  connection.onRequest('elicitation/create', (raw, ctx) async {
    final req = CreateElicitationRequest.fromJson(raw, r'$.params');
    final response = await handler.elicitationCreate(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/request_permission', (raw, ctx) async {
    final req = RequestPermissionRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionRequestPermission(req, ctx);
    return response.toJson();
  });
  connection.onNotification('auth/status_update', (raw) async {
    final notif = AuthStatusUpdateNotification.fromJson(raw, r'$.params');
    await handler.authStatusUpdate(notif);
  });
  connection.onNotification('elicitation/complete', (raw) async {
    final notif = CompleteElicitationNotification.fromJson(raw, r'$.params');
    await handler.elicitationComplete(notif);
  });
  connection.onNotification('session/update', (raw) async {
    final notif = UpdateSessionNotification.fromJson(raw, r'$.params');
    await handler.sessionUpdate(notif);
  });
}
