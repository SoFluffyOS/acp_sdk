// End-to-end bidirectional ACP v1 Client and Agent example over MemoryTransport.
//
// Run with:
//   dart run example/acp_sdk_example.dart

import 'package:acp_sdk/v1.dart';

final class ExampleAgent extends AcpAgentHandler {
  ExampleAgent(this.client);

  final AcpClientPeer client;

  @override
  Future<InitializeResponse> initialize(
    InitializeRequest params,
    AcpRequestContext context,
  ) async => InitializeResponse(
    protocolVersion: params.protocolVersion,
    agentCapabilities: const AgentCapabilities(loadSession: true),
  );

  @override
  Future<NewSessionResponse> sessionNew(
    NewSessionRequest params,
    AcpRequestContext context,
  ) async => const NewSessionResponse(sessionId: 'session-1');

  @override
  Future<PromptResponse> sessionPrompt(
    PromptRequest params,
    AcpRequestContext context,
  ) async {
    await client.sessionUpdate(
      SessionNotification(
        sessionId: params.sessionId,
        update: const SessionUpdateAgentMessageChunk(
          ContentChunk(
            content: ContentBlockText(TextContent(text: 'Hello from acp_sdk!')),
          ),
        ),
      ),
    );
    return const PromptResponse(stopReason: StopReason.endTurn);
  }
}

final class ExampleClient extends AcpClientHandler {
  @override
  void sessionUpdate(SessionNotification params) {
    switch (params.update) {
      case SessionUpdateAgentMessageChunk(:final value):
        if (value.content case ContentBlockText(:final value)) {
          print('[agent] ${value.text}');
        }
      case SessionUpdateUnknown(:final discriminator):
        print('[agent] forward-compatible update: $discriminator');
      default:
        break;
    }
  }
}

Future<void> main() async {
  final (clientTransport, agentTransport) = MemoryTransport.createPair();
  final clientConn = AcpConnection(clientTransport);
  final agentConn = AcpConnection(agentTransport);

  registerClientHandler(clientConn, ExampleClient());
  registerAgentHandler(agentConn, ExampleAgent(AcpClientPeer(agentConn)));

  final agent = AcpAgentClient(clientConn);
  final init = await agent.initialize(
    const InitializeRequest(protocolVersion: 1),
  );
  print('Negotiated protocol v${init.protocolVersion}');

  final session = await agent.sessionNew(
    const NewSessionRequest(cwd: '/workspace'),
  );
  final prompt = await agent.sessionPrompt(
    PromptRequest(
      sessionId: session.sessionId,
      prompt: const <ContentBlock>[
        ContentBlockText(TextContent(text: 'Say hello')),
      ],
    ),
  );
  print('Prompt finished with stopReason=${prompt.stopReason.value}');

  await clientConn.close();
  await agentConn.close();
}
