// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source: agentclientprotocol/agent-client-protocol @ schema-v1.39.0 (stable)
// ignore_for_file: lines_longer_than_80_chars, unused_import

library;

import 'dart:async';

import '../../runtime/connection.dart';
import '../../runtime/exceptions.dart';
import '../../runtime/json_utils.dart';
import 'schema.g.dart';

/// Metadata describing the generated ACP schema track.
abstract final class AcpTrackInfo {
  static const String trackId = 'v1';
  static const String schemaTag = 'schema-v1.39.0';
  static const String channel = 'stable';
  static const int protocolVersion = 1;
}

/// Wire method name constants for [AcpAgentMethods].
abstract final class AcpAgentMethods {
  static const String initialize = 'initialize';
  static const String authenticate = 'authenticate';
  static const String sessionNew = 'session/new';
  static const String sessionLoad = 'session/load';
  static const String sessionSetMode = 'session/set_mode';
  static const String sessionSetConfigOption = 'session/set_config_option';
  static const String sessionPrompt = 'session/prompt';
  static const String sessionCancel = 'session/cancel';
  static const String sessionList = 'session/list';
  static const String sessionDelete = 'session/delete';
  static const String sessionOptions = 'session/options';
  static const String sessionSetTitle = 'session/set_title';
  static const String sessionResume = 'session/resume';
  static const String sessionClose = 'session/close';
  static const String logout = 'logout';
  static const String authStatus = 'auth/status';
}

/// Wire method name constants for [AcpClientMethods].
abstract final class AcpClientMethods {
  static const String sessionRequestPermission = 'session/request_permission';
  static const String sessionUpdate = 'session/update';
  static const String fsWriteTextFile = 'fs/write_text_file';
  static const String fsReadTextFile = 'fs/read_text_file';
  static const String terminalCreate = 'terminal/create';
  static const String terminalOutput = 'terminal/output';
  static const String terminalRelease = 'terminal/release';
  static const String terminalWaitForExit = 'terminal/wait_for_exit';
  static const String terminalKill = 'terminal/kill';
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

  /// Sends `authenticate` request.
  Future<AuthenticateResponse> authenticate(
    AuthenticateRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<AuthenticateResponse>(
    'authenticate',
    params.toJson(),
    (raw) => AuthenticateResponse.fromJson(raw, r'$.result'),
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

  /// Sends `logout` request.
  Future<LogoutResponse> logout(
    LogoutRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<LogoutResponse>(
    'logout',
    params.toJson(),
    (raw) => LogoutResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `session/cancel` notification.
  Future<void> sessionCancel(CancelNotification params) =>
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

  /// Sends `session/load` request.
  Future<LoadSessionResponse> sessionLoad(
    LoadSessionRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<LoadSessionResponse>(
    'session/load',
    params.toJson(),
    (raw) => LoadSessionResponse.fromJson(raw, r'$.result'),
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

  /// Sends `session/set_mode` request.
  Future<SetSessionModeResponse> sessionSetMode(
    SetSessionModeRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<SetSessionModeResponse>(
    'session/set_mode',
    params.toJson(),
    (raw) => SetSessionModeResponse.fromJson(raw, r'$.result'),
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

  /// Sends `fs/read_text_file` request.
  Future<ReadTextFileResponse> fsReadTextFile(
    ReadTextFileRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<ReadTextFileResponse>(
    'fs/read_text_file',
    params.toJson(),
    (raw) => ReadTextFileResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `fs/write_text_file` request.
  Future<WriteTextFileResponse> fsWriteTextFile(
    WriteTextFileRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<WriteTextFileResponse>(
    'fs/write_text_file',
    params.toJson(),
    (raw) => WriteTextFileResponse.fromJson(raw, r'$.result'),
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
  Future<void> sessionUpdate(SessionNotification params) =>
      connection.sendNotification('session/update', params.toJson());

  /// Sends `terminal/create` request.
  Future<CreateTerminalResponse> terminalCreate(
    CreateTerminalRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<CreateTerminalResponse>(
    'terminal/create',
    params.toJson(),
    (raw) => CreateTerminalResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `terminal/kill` request.
  Future<KillTerminalResponse> terminalKill(
    KillTerminalRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<KillTerminalResponse>(
    'terminal/kill',
    params.toJson(),
    (raw) => KillTerminalResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `terminal/output` request.
  Future<TerminalOutputResponse> terminalOutput(
    TerminalOutputRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<TerminalOutputResponse>(
    'terminal/output',
    params.toJson(),
    (raw) => TerminalOutputResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `terminal/release` request.
  Future<ReleaseTerminalResponse> terminalRelease(
    ReleaseTerminalRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<ReleaseTerminalResponse>(
    'terminal/release',
    params.toJson(),
    (raw) => ReleaseTerminalResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );

  /// Sends `terminal/wait_for_exit` request.
  Future<WaitForTerminalExitResponse> terminalWaitForExit(
    WaitForTerminalExitRequest params, {
    Duration? timeout,
    AcpCancelToken? cancelToken,
  }) => connection.sendRequest<WaitForTerminalExitResponse>(
    'terminal/wait_for_exit',
    params.toJson(),
    (raw) => WaitForTerminalExitResponse.fromJson(raw, r'$.result'),
    timeout: timeout,
    cancelToken: cancelToken,
  );
}

/// Base handler for implementing an ACP Agent.
///
/// Every method has a safe default implementation (returning JSON-RPC `-32601 Method not found` for requests, or no-op for notifications) so future upstream schema additions never break existing subclasses.
abstract mixin class AcpAgentHandler {
  /// Handles incoming `auth/status` request.
  FutureOr<AuthStatusResponse> authStatus(
    AuthStatusRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('auth/status');

  /// Handles incoming `authenticate` request.
  FutureOr<AuthenticateResponse> authenticate(
    AuthenticateRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('authenticate');

  /// Handles incoming `initialize` request.
  FutureOr<InitializeResponse> initialize(
    InitializeRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('initialize');

  /// Handles incoming `logout` request.
  FutureOr<LogoutResponse> logout(
    LogoutRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('logout');

  /// Handles incoming `session/cancel` notification.
  FutureOr<void> sessionCancel(CancelNotification params) {}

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

  /// Handles incoming `session/load` request.
  FutureOr<LoadSessionResponse> sessionLoad(
    LoadSessionRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/load');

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

  /// Handles incoming `session/set_mode` request.
  FutureOr<SetSessionModeResponse> sessionSetMode(
    SetSessionModeRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/set_mode');

  /// Handles incoming `session/set_title` request.
  FutureOr<SetSessionTitleResponse> sessionSetTitle(
    SetSessionTitleRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/set_title');
}

/// Registers all typed request and notification handlers from [handler] on [connection].
void registerAgentHandler(AcpConnection connection, AcpAgentHandler handler) {
  connection.onRequest('auth/status', (raw, ctx) async {
    final req = AuthStatusRequest.fromJson(raw, r'$.params');
    final response = await handler.authStatus(req, ctx);
    return response.toJson();
  });
  connection.onRequest('authenticate', (raw, ctx) async {
    final req = AuthenticateRequest.fromJson(raw, r'$.params');
    final response = await handler.authenticate(req, ctx);
    return response.toJson();
  });
  connection.onRequest('initialize', (raw, ctx) async {
    final req = InitializeRequest.fromJson(raw, r'$.params');
    final response = await handler.initialize(req, ctx);
    return response.toJson();
  });
  connection.onRequest('logout', (raw, ctx) async {
    final req = LogoutRequest.fromJson(raw, r'$.params');
    final response = await handler.logout(req, ctx);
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
  connection.onRequest('session/load', (raw, ctx) async {
    final req = LoadSessionRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionLoad(req, ctx);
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
  connection.onRequest('session/set_mode', (raw, ctx) async {
    final req = SetSessionModeRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionSetMode(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/set_title', (raw, ctx) async {
    final req = SetSessionTitleRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionSetTitle(req, ctx);
    return response.toJson();
  });
  connection.onNotification('session/cancel', (raw) async {
    final notif = CancelNotification.fromJson(raw, r'$.params');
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

  /// Handles incoming `fs/read_text_file` request.
  FutureOr<ReadTextFileResponse> fsReadTextFile(
    ReadTextFileRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('fs/read_text_file');

  /// Handles incoming `fs/write_text_file` request.
  FutureOr<WriteTextFileResponse> fsWriteTextFile(
    WriteTextFileRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('fs/write_text_file');

  /// Handles incoming `session/request_permission` request.
  FutureOr<RequestPermissionResponse> sessionRequestPermission(
    RequestPermissionRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('session/request_permission');

  /// Handles incoming `session/update` notification.
  FutureOr<void> sessionUpdate(SessionNotification params) {}

  /// Handles incoming `terminal/create` request.
  FutureOr<CreateTerminalResponse> terminalCreate(
    CreateTerminalRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('terminal/create');

  /// Handles incoming `terminal/kill` request.
  FutureOr<KillTerminalResponse> terminalKill(
    KillTerminalRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('terminal/kill');

  /// Handles incoming `terminal/output` request.
  FutureOr<TerminalOutputResponse> terminalOutput(
    TerminalOutputRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('terminal/output');

  /// Handles incoming `terminal/release` request.
  FutureOr<ReleaseTerminalResponse> terminalRelease(
    ReleaseTerminalRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('terminal/release');

  /// Handles incoming `terminal/wait_for_exit` request.
  FutureOr<WaitForTerminalExitResponse> terminalWaitForExit(
    WaitForTerminalExitRequest params,
    AcpRequestContext context,
  ) => throw AcpRpcException.methodNotFound('terminal/wait_for_exit');
}

/// Registers all typed request and notification handlers from [handler] on [connection].
void registerClientHandler(AcpConnection connection, AcpClientHandler handler) {
  connection.onRequest('elicitation/create', (raw, ctx) async {
    final req = CreateElicitationRequest.fromJson(raw, r'$.params');
    final response = await handler.elicitationCreate(req, ctx);
    return response.toJson();
  });
  connection.onRequest('fs/read_text_file', (raw, ctx) async {
    final req = ReadTextFileRequest.fromJson(raw, r'$.params');
    final response = await handler.fsReadTextFile(req, ctx);
    return response.toJson();
  });
  connection.onRequest('fs/write_text_file', (raw, ctx) async {
    final req = WriteTextFileRequest.fromJson(raw, r'$.params');
    final response = await handler.fsWriteTextFile(req, ctx);
    return response.toJson();
  });
  connection.onRequest('session/request_permission', (raw, ctx) async {
    final req = RequestPermissionRequest.fromJson(raw, r'$.params');
    final response = await handler.sessionRequestPermission(req, ctx);
    return response.toJson();
  });
  connection.onRequest('terminal/create', (raw, ctx) async {
    final req = CreateTerminalRequest.fromJson(raw, r'$.params');
    final response = await handler.terminalCreate(req, ctx);
    return response.toJson();
  });
  connection.onRequest('terminal/kill', (raw, ctx) async {
    final req = KillTerminalRequest.fromJson(raw, r'$.params');
    final response = await handler.terminalKill(req, ctx);
    return response.toJson();
  });
  connection.onRequest('terminal/output', (raw, ctx) async {
    final req = TerminalOutputRequest.fromJson(raw, r'$.params');
    final response = await handler.terminalOutput(req, ctx);
    return response.toJson();
  });
  connection.onRequest('terminal/release', (raw, ctx) async {
    final req = ReleaseTerminalRequest.fromJson(raw, r'$.params');
    final response = await handler.terminalRelease(req, ctx);
    return response.toJson();
  });
  connection.onRequest('terminal/wait_for_exit', (raw, ctx) async {
    final req = WaitForTerminalExitRequest.fromJson(raw, r'$.params');
    final response = await handler.terminalWaitForExit(req, ctx);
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
    final notif = SessionNotification.fromJson(raw, r'$.params');
    await handler.sessionUpdate(notif);
  });
}
