import 'dart:async';

import 'package:acp_sdk/v1.dart' as v1;
import 'package:acp_sdk/v2.dart' as v2;
import 'package:test/test.dart';

final class _TestV1Agent extends v1.AcpAgentHandler {
  _TestV1Agent(this.clientPeer);

  final v1.AcpClientPeer clientPeer;
  final Completer<void> cancelledObserved = Completer<void>();

  @override
  Future<v1.InitializeResponse> initialize(
    v1.InitializeRequest params,
    v1.AcpRequestContext context,
  ) async {
    return v1.InitializeResponse(
      protocolVersion: params.protocolVersion,
      agentCapabilities: const v1.AgentCapabilities(loadSession: true),
    );
  }

  @override
  Future<v1.NewSessionResponse> sessionNew(
    v1.NewSessionRequest params,
    v1.AcpRequestContext context,
  ) async {
    return const v1.NewSessionResponse(sessionId: 'sess-1');
  }

  @override
  Future<v1.PromptResponse> sessionPrompt(
    v1.PromptRequest params,
    v1.AcpRequestContext context,
  ) async {
    // Demonstrate bidirectional agent -> client call during prompt execution.
    if (params.sessionId == 'sess-cancel') {
      await context.cancelToken.onCancelled;
      if (!cancelledObserved.isCompleted) cancelledObserved.complete();
      throw const v1.AcpCancelledException('Prompt cancelled by client');
    }

    final file = await clientPeer.fsReadTextFile(
      v1.ReadTextFileRequest(sessionId: params.sessionId, path: 'README.md'),
    );

    await clientPeer.sessionUpdate(
      v1.SessionNotification(
        sessionId: params.sessionId,
        update: v1.SessionUpdateAgentMessageChunk(
          v1.ContentChunk(
            content: v1.ContentBlockText(
              v1.TextContent(text: 'Read: ${file.content}'),
            ),
          ),
        ),
      ),
    );

    return const v1.PromptResponse(stopReason: v1.StopReason.endTurn);
  }
}

final class _TestV1Client extends v1.AcpClientHandler {
  final List<v1.SessionNotification> updates = <v1.SessionNotification>[];

  @override
  Future<v1.ReadTextFileResponse> fsReadTextFile(
    v1.ReadTextFileRequest params,
    v1.AcpRequestContext context,
  ) async {
    return v1.ReadTextFileResponse(content: 'content-of-${params.path}');
  }

  @override
  void sessionUpdate(v1.SessionNotification params) {
    updates.add(params);
  }
}

final class _TestV2Agent extends v2.AcpAgentHandler {
  @override
  Future<v2.InitializeResponse> initialize(
    v2.InitializeRequest params,
    v2.AcpRequestContext context,
  ) async {
    return v2.InitializeResponse(
      protocolVersion: params.protocolVersion,
      info: const v2.Implementation(name: 'test-v2-agent', version: '1.0.0'),
    );
  }
}

void main() {
  group('End-to-end bidirectional ACP v1 connection', () {
    test(
      'initialize, sessionNew, bidirectional prompt + fsReadTextFile + sessionUpdate',
      () async {
        final (clientTransport, agentTransport) =
            v1.MemoryTransport.createPair();
        final clientConn = v1.AcpConnection(clientTransport);
        final agentConn = v1.AcpConnection(agentTransport);

        final clientHandler = _TestV1Client();
        v1.registerClientHandler(clientConn, clientHandler);
        final agentClient = v1.AcpAgentClient(clientConn);

        final clientPeer = v1.AcpClientPeer(agentConn);
        final agentHandler = _TestV1Agent(clientPeer);
        v1.registerAgentHandler(agentConn, agentHandler);

        final initRes = await agentClient.initialize(
          const v1.InitializeRequest(protocolVersion: 1),
        );
        expect(initRes.protocolVersion, 1);
        expect(initRes.agentCapabilities.loadSession, isTrue);

        final sessionRes = await agentClient.sessionNew(
          const v1.NewSessionRequest(cwd: '/project'),
        );
        expect(sessionRes.sessionId, 'sess-1');

        final promptRes = await agentClient.sessionPrompt(
          const v1.PromptRequest(
            sessionId: 'sess-1',
            prompt: <v1.ContentBlock>[
              v1.ContentBlockText(v1.TextContent(text: 'Summarize README')),
            ],
          ),
        );
        expect(promptRes.stopReason, v1.StopReason.endTurn);

        // Give notification delivery a microtask tick
        await Future<void>.delayed(const Duration(milliseconds: 10));
        expect(clientHandler.updates, hasLength(1));
        final chunk =
            clientHandler.updates.first.update
                as v1.SessionUpdateAgentMessageChunk;
        final text = chunk.value.content as v1.ContentBlockText;
        expect(text.value.text, 'Read: content-of-README.md');

        await clientConn.close();
        await agentConn.close();
      },
    );

    test(
      'unimplemented handler method returns -32601 without breaking subclasses',
      () async {
        final (clientTransport, agentTransport) =
            v1.MemoryTransport.createPair();
        final clientConn = v1.AcpConnection(clientTransport);
        final agentConn = v1.AcpConnection(agentTransport);

        final agentClient = v1.AcpAgentClient(clientConn);
        v1.registerAgentHandler(
          agentConn,
          _TestV1Agent(v1.AcpClientPeer(agentConn)),
        );

        await expectLater(
          agentClient.logout(const v1.LogoutRequest()),
          throwsA(
            isA<v1.AcpRpcException>().having(
              (e) => e.code,
              'code',
              v1.AcpRpcException.methodNotFoundCode,
            ),
          ),
        );

        await clientConn.close();
        await agentConn.close();
      },
    );

    test(
      'malformed incoming params return -32602 Invalid params instead of crashing',
      () async {
        final (clientTransport, agentTransport) =
            v1.MemoryTransport.createPair();
        final clientConn = v1.AcpConnection(clientTransport);
        final agentConn = v1.AcpConnection(agentTransport);

        v1.registerAgentHandler(
          agentConn,
          _TestV1Agent(v1.AcpClientPeer(agentConn)),
        );

        // Missing required `protocolVersion` field
        await expectLater(
          clientConn.sendRequest<Object?>('initialize', <String, Object?>{
            'protocolVersion': 'not-an-int',
          }, (r) => r),
          throwsA(
            isA<v1.AcpRpcException>().having(
              (e) => e.code,
              'code',
              v1.AcpRpcException.invalidParamsCode,
            ),
          ),
        );

        await clientConn.close();
        await agentConn.close();
      },
    );

    test(
      r'AcpCancelToken propagates $/cancel_request to remote handler',
      () async {
        final (clientTransport, agentTransport) =
            v1.MemoryTransport.createPair();
        final clientConn = v1.AcpConnection(clientTransport);
        final agentConn = v1.AcpConnection(agentTransport);

        final agentClient = v1.AcpAgentClient(clientConn);
        final agentHandler = _TestV1Agent(v1.AcpClientPeer(agentConn));
        v1.registerAgentHandler(agentConn, agentHandler);

        final token = v1.AcpCancelToken();
        final future = agentClient.sessionPrompt(
          const v1.PromptRequest(
            sessionId: 'sess-cancel',
            prompt: <v1.ContentBlock>[],
          ),
          cancelToken: token,
        );

        // Allow request to reach agent handler before cancelling.
        await Future<void>.delayed(const Duration(milliseconds: 10));
        token.cancel();

        await expectLater(future, throwsA(isA<v1.AcpCancelledException>()));
        await agentHandler.cancelledObserved.future.timeout(
          const Duration(seconds: 2),
        );

        await clientConn.close();
        await agentConn.close();
      },
    );

    test('custom extension methods work via onUnknownRequest', () async {
      final (clientTransport, agentTransport) = v1.MemoryTransport.createPair();
      final clientConn = v1.AcpConnection(clientTransport);
      final agentConn = v1.AcpConnection(
        agentTransport,
        onUnknownRequest: (method, params, _) async {
          if (method == '_vendor/ping') {
            return <String, Object?>{'pong': true, 'echo': params};
          }
          throw v1.AcpRpcException.methodNotFound(method);
        },
      );

      final res = await clientConn.sendRequest<Map<String, Object?>>(
        '_vendor/ping',
        <String, Object?>{'n': 1},
        v1.AcpJson.expectMap,
      );
      expect(res['pong'], isTrue);

      await clientConn.close();
      await agentConn.close();
    });
  });

  group('End-to-end ACP v2 connection', () {
    test('v2 initialize handshake succeeds', () async {
      final (clientTransport, agentTransport) = v2.MemoryTransport.createPair();
      final clientConn = v2.AcpConnection(clientTransport);
      final agentConn = v2.AcpConnection(agentTransport);

      v2.registerAgentHandler(agentConn, _TestV2Agent());
      final agentClient = v2.AcpAgentClient(clientConn);

      final res = await agentClient.initialize(
        const v2.InitializeRequest(
          protocolVersion: 2,
          info: v2.Implementation(name: 'test-v2-client', version: '1.0.0'),
        ),
      );
      expect(res.protocolVersion, 2);
      expect(res.info.name, 'test-v2-agent');

      await clientConn.close();
      await agentConn.close();
    });
  });
}
