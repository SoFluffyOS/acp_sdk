<p align="center">
  <a href="https://agentclientprotocol.sofluffy.io">
    <img src="https://agentclientprotocol.sofluffy.io/images/logo.svg" alt="acp_sdk" width="96" height="96">
  </a>
</p>

<h1 align="center">acp_sdk</h1>

<p align="center">
  <b>Agent Client Protocol for Dart — generated straight from the official schemas, with no runtime dependencies.</b>
</p>

<p align="center">
  <a href="https://agentclientprotocol.sofluffy.io"><img src="https://img.shields.io/badge/docs-agentclientprotocol.sofluffy.io-0084D1" alt="Docs"></a>
  <a href="https://pub.dev/packages/acp_sdk"><img src="https://img.shields.io/pub/v/acp_sdk?color=0084D1" alt="pub.dev"></a>
  <a href="https://github.com/SoFluffyOS/acp_sdk/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT"></a>
  <a href="https://github.com/sponsors/simonpham"><img src="https://img.shields.io/badge/sponsor-%E2%9D%A4-db61a2" alt="Sponsor"></a>
</p>

Hi folks 👋

The [Agent Client Protocol (ACP)](https://agentclientprotocol.com) moves fast across stable v1, unstable proposals, and v2 betas. Hand-maintained SDKs fall behind, break when an agent sends a new union variant or enum string, or pull in heavy codegen dependencies.

**`acp_sdk`** generates typed Dart 3 models, sealed unions, extensible enums, and JSON-RPC 2.0 stubs straight from the official [`agent-client-protocol`](https://github.com/agentclientprotocol/agent-client-protocol) schema releases — automatically synced every 6 hours by GitHub Actions.

- 🧩 **Zero runtime dependencies.** Pure Dart SDK (`dart:async`, `dart:convert`, `dart:typed_data`). No `build_runner`, `json_annotation`, or `freezed` conflicts.
- 🌐 **Runs everywhere.** `runtime.dart` and all schema tracks avoid `dart:io`, so they work on Dart VM, Flutter, Web, and WASM. Optional `dart:io` helpers live in `stdio.dart`.
- 🛡️ **Built not to crash on real agents.** Respects every `x-deserialize-*` schema hint, keeps unknown enum/union values and extra JSON fields intact, and caps NDJSON line memory.
- 📦 **All tracks, isolated.** Import only the track you use (`v1`, `v1_unstable`, `v2`, `v2_unstable`) — unused tracks tree-shake to zero bytes.

Read the full guides and auto-generated API tables at **[agentclientprotocol.sofluffy.io](https://agentclientprotocol.sofluffy.io)**.

---

## 📦 Install

Requires Dart `^3.8.0`.

```bash
dart pub add acp_sdk
```

Pick the entrypoint for the protocol track you want:

| Import | Track | Upstream tag | Protocol |
| :--- | :--- | :--- | :---: |
| `package:acp_sdk/acp_sdk.dart` | Default (`v1` stable + runtime) | `schema-v1.37.0` | v1 |
| `package:acp_sdk/v1.dart` | ACP v1 stable | `schema-v1.37.0` | v1 |
| `package:acp_sdk/v1_unstable.dart` | ACP v1 unstable (incl. proxy) | `schema-v1.37.0` | v1 |
| `package:acp_sdk/v2.dart` | ACP v2 stable | `schema-v2.0.0-beta.6` | v2 |
| `package:acp_sdk/v2_unstable.dart` | ACP v2 unstable (incl. proxy) | `schema-v2.0.0-beta.6` | v2 |
| `package:acp_sdk/runtime.dart` | Shared JSON-RPC 2.0 & transports only | — | — |
| `package:acp_sdk/stdio.dart` | `dart:io` helpers for `stdin`/`stdout` & `Process` | — | — |

---

## 🚀 Quick start

### Implement an Agent and connect a Client

`AcpAgentHandler` and `AcpClientHandler` provide safe defaults (`-32601 Method not found` for unimplemented requests, no-op for notifications), so new upstream methods never break your subclasses.

```dart
import 'package:acp_sdk/v1.dart';

final class MyAgent extends AcpAgentHandler {
  MyAgent(this.client);
  final AcpClientPeer client;

  @override
  Future<InitializeResponse> initialize(
    InitializeRequest params,
    AcpRequestContext context,
  ) async =>
      InitializeResponse(
        protocolVersion: params.protocolVersion,
        agentCapabilities: const AgentCapabilities(loadSession: true),
      );

  @override
  Future<NewSessionResponse> sessionNew(
    NewSessionRequest params,
    AcpRequestContext context,
  ) async =>
      const NewSessionResponse(sessionId: 'session-1');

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
            content: ContentBlockText(TextContent(text: 'Hello from Dart!')),
          ),
        ),
      ),
    );
    return const PromptResponse(stopReason: StopReason.endTurn);
  }
}

final class MyClient extends AcpClientHandler {
  @override
  void sessionUpdate(SessionNotification params) {
    switch (params.update) {
      case SessionUpdateAgentMessageChunk(:final value):
        if (value.content case ContentBlockText(:final value)) {
          print(value.text);
        }
      case SessionUpdateUnknown(:final discriminator):
        // Forward-compatible: never throws on newer protocol variants.
        print('Unknown update: $discriminator');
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
      prompt: const [ContentBlockText(TextContent(text: 'Say hello'))],
    ),
  );

  await clientConn.close();
  await agentConn.close();
}
```

### Talk to a subprocess agent over stdio

```dart
import 'dart:io';

import 'package:acp_sdk/stdio.dart';
import 'package:acp_sdk/v1.dart';

Future<void> connect() async {
  final process = await Process.start('my-acp-agent', const ['--acp']);
  final transport = createProcessTransport(
    process,
    onProtocolNoise: (line, _) => stderr.writeln('[agent stdout] $line'),
  );

  final conn = AcpConnection(transport);
  final agent = AcpAgentClient(conn);
  final init = await agent.initialize(const InitializeRequest(protocolVersion: 1));
  print('Connected to ACP v${init.protocolVersion}');

  await conn.close();
  process.kill();
}
```

### Target ACP v2

```dart
import 'package:acp_sdk/v2.dart' as v2;

const req = v2.InitializeRequest(
  protocolVersion: 2,
  info: v2.Implementation(name: 'my-editor', version: '1.0.0'),
);
```

---

## 🛡️ Safe parsing & runtime design

- **All ACP schema hints implemented:** `x-deserialize-default-on-error`, `x-deserialize-default-on-null`, and `x-deserialize-skip-invalid-items` are wired directly into generated decoders.
- **Forward-compatible types:** Extensible enums use zero-cost Dart `extension type const` wrappers (`ToolKind`, `ErrorCode`, `StopReason`), every `sealed class` union includes a `*Unknown` fallback, and unrecognized object keys round-trip in `extra`.
- **Safe JSON numbers:** `AcpJson.expectDouble` widens `int` to `double`, and `AcpJson.expectInt` accepts exact whole doubles (like `42.0`) while rejecting fractional values, `NaN`, and `Infinity`.
- **Bounded-memory NDJSON transport:** Single-pass byte framing handles split multi-byte UTF-8 chunks, enforces `maxLineBytes` (16 MiB default) so runaway output cannot OOM the host, and routes stray CLI banners on stdout to `onProtocolNoise`.
- **Low overhead & clean lifecycle:** Zero-copy `expectMap` and internal `_fromMap` union delegation, canonical function tear-offs instead of per-field closures, `Object.hash` without list allocations, and automatic `AcpCancelToken` listener detachment on request completion.

See [Safe Parsing & Performance](https://agentclientprotocol.sofluffy.io/docs/guides/safe-parsing) and [Transports & Connections](https://agentclientprotocol.sofluffy.io/docs/guides/transports) for details.

---

## 🛠️ Syncing & generating locally

```bash
# 1. Sync latest schema-v* releases (stable + unstable) from upstream GitHub
dart run tool/sync_schemas.dart

# 2. Regenerate all Dart tracks and Markdown docs references
dart run tool/generate.dart
dart run tool/generate_docs.dart

# 3. Verify zero drift, formatting, strict lints, example, and tests
dart run tool/generate.dart --check
dart run tool/generate_docs.dart --check
dart analyze --fatal-infos
dart test

# 4. Build the Jaspr static site (optional)
cd site && dart pub get && dart run tool/check_docs.dart && dart run jaspr_cli:jaspr build
```

GitHub Actions automates all of this:
- [sync-schema.yml](https://github.com/SoFluffyOS/acp_sdk/blob/main/.github/workflows/sync-schema.yml) — checks upstream every 6 hours, regenerates SDK + docs, runs all checks, and opens a PR.
- [ci.yml](https://github.com/SoFluffyOS/acp_sdk/blob/main/.github/workflows/ci.yml) — verifies codegen determinism, formatting, strict analysis, example, tests, `dart pub publish --dry-run`, and `jaspr build`.
- [deploy-docs.yml](https://github.com/SoFluffyOS/acp_sdk/blob/main/.github/workflows/deploy-docs.yml) — builds and deploys the Jaspr docs site to Cloudflare Pages at [agentclientprotocol.sofluffy.io](https://agentclientprotocol.sofluffy.io).

---

## ❤️ Sponsor

`acp_sdk` is free and open source under [SoFluffyOS](https://github.com/SoFluffyOS) · [sofluffy.io](https://sofluffy.io). If it saves you time, you can [sponsor me on GitHub](https://github.com/sponsors/simonpham) ❤️

## 📜 License

[MIT](https://github.com/SoFluffyOS/acp_sdk/blob/main/LICENSE)

## Happy Coding 🚀
