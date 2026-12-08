---
order: 2
---

# Quick Start

Build a strongly typed, bidirectional ACP v1 Client and Agent in pure Dart.

## Implementing an Agent

Extend or mix in `AcpAgentHandler`. Every method has a safe default implementation (`-32601 Method not found` for requests, no-op for notifications), so future upstream schema additions never break your handler.

```dart
import 'package:acp_sdk/v1.dart';

final class MyAgent extends AcpAgentHandler {
  MyAgent(this.client);
  final AcpClientPeer client;

  @override
  Future<InitializeResponse> initialize(
    InitializeRequest params,
    AcpRequestContext context,
  ) async {
    return InitializeResponse(
      protocolVersion: params.protocolVersion,
      agentCapabilities: const AgentCapabilities(loadSession: true),
    );
  }

  @override
  Future<NewSessionResponse> sessionNew(
    NewSessionRequest params,
    AcpRequestContext context,
  ) async {
    return const NewSessionResponse(sessionId: 'sess-1');
  }

  @override
  Future<PromptResponse> sessionPrompt(
    PromptRequest params,
    AcpRequestContext context,
  ) async {
    // Stream an update back to the client while handling the prompt.
    await client.sessionUpdate(
      SessionNotification(
        sessionId: params.sessionId,
        update: const SessionUpdateAgentMessageChunk(
          ContentChunk(
            content: ContentBlockText(TextContent(text: 'Hello from Dart!')),
          ),
        ),
      ),
    );
    return const PromptResponse(stopReason: StopReason.endTurn);
  }
}
```

## Connecting a Client

Use `MemoryTransport.createPair()` for in-process testing or [NdjsonTransport](../guides/transports.md) for subprocesses over stdio:

```dart
import 'package:acp_sdk/v1.dart';

final class MyClient extends AcpClientHandler {
  @override
  void sessionUpdate(SessionNotification params) {
    switch (params.update) {
      case SessionUpdateAgentMessageChunk(:final value):
        if (value.content case ContentBlockText(:final value)) {
          print(value.text);
        }
      case SessionUpdateUnknown(:final discriminator):
        print('Forward-compatible unknown update: $discriminator');
      default:
        break;
    }
  }
}

Future<void> main() async {
  final (clientTransport, agentTransport) = MemoryTransport.createPair();
  final clientConn = AcpConnection(clientTransport);
  final agentConn = AcpConnection(agentTransport);

  registerClientHandler(clientConn, MyClient());
  registerAgentHandler(agentConn, MyAgent(AcpClientPeer(agentConn)));

  final agent = AcpAgentClient(clientConn);
  await agent.initialize(const InitializeRequest(protocolVersion: 1));
  final session = await agent.sessionNew(const NewSessionRequest(cwd: '/repo'));
  await agent.sessionPrompt(
    PromptRequest(
      sessionId: session.sessionId,
      prompt: const [
        ContentBlockText(TextContent(text: 'Say hello')),
      ],
    ),
  );

  await clientConn.close();
  await agentConn.close();
}
```

## Targeting ACP v2

Import `package:acp_sdk/v2.dart` (optionally prefixed if supporting both v1 and v2 in the same application):

```dart
import 'package:acp_sdk/v2.dart' as v2;

final req = const v2.InitializeRequest(
  protocolVersion: 2,
  info: v2.Implementation(name: 'my-editor', version: '1.0.0'),
);
```

See [Transports & Connections](../guides/transports.md) to connect to real agent subprocesses over stdio.
