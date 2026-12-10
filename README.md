# `acp_sdk`

Auto-generated, **zero-dependency** Dart 3 SDK for the [Agent Client Protocol (ACP)](https://github.com/agentclientprotocol/agent-client-protocol), tracking **every upstream schema track** automatically via GitHub Actions.

**Documentation & Schema Reference:** [agentclientprotocol.sofluffy.io](https://agentclientprotocol.sofluffy.io) · **Source:** [SoFluffyOS/acp_sdk](https://github.com/SoFluffyOS/acp_sdk)

## Why `acp_sdk`?

- **Tracks all upstream ACP schema tracks automatically:**
  - `package:acp_sdk/acp_sdk.dart` — default stable track (`v1`) + runtime
  - `package:acp_sdk/v1.dart` — ACP v1 stable (`schema-v1.36.1`)
  - `package:acp_sdk/v1_unstable.dart` — ACP v1 unstable (`schema-v1.36.1`)
  - `package:acp_sdk/v2.dart` — ACP v2 stable (`schema-v2.0.0-beta.5`)
  - `package:acp_sdk/v2_unstable.dart` — ACP v2 unstable (`schema-v2.0.0-beta.5`)
  - `package:acp_sdk/runtime.dart` — platform-agnostic runtime (no `dart:io`; works on VM, Flutter, Web, WASM)
  - `package:acp_sdk/stdio.dart` — optional `dart:io` helpers for `stdin`/`stdout` and `Process`
  - New upstream major tracks (`v3`, etc.) are discovered automatically by `tool/sync_schemas.dart`.
- **Zero runtime dependencies & no `build_runner`:** Pure Dart SDK codegen compiles in milliseconds with zero pub dependency conflicts.
- **Fault-tolerant & forward-compatible by construction:**
  - Honors every ACP schema hint: `x-deserialize-default-on-error`, `x-deserialize-default-on-null`, and `x-deserialize-skip-invalid-items`.
  - Extensible `extension type` enums (`ToolKind`, `ErrorCode`, `StopReason`, etc.) never throw on unknown future values.
  - Dart 3 `sealed class` unions (`ContentBlock`, `SessionUpdate`, `ToolCallContent`, `SessionConfigOption`, etc.) always include a forward-compatible `*Unknown` variant that round-trips verbatim.
  - Safe JSON number coercion (`int` ↔ `double` without Dart runtime `TypeError`s).
  - Unrecognized JSON object keys are preserved losslessly in `extra`.
  - Generated `AcpAgentHandler` and `AcpClientHandler` mixins provide safe defaults (`-32601 Method not found` / no-op) so upstream method additions never break existing subclasses.
- **Performance & memory safety:**
  - Zero-copy `AcpJson.expectMap` on `jsonDecode` output and zero-copy `_fromMap` union delegation (no map cloning on hot streaming paths).
  - Direct function tear-offs instead of per-field closures, and `Object.hash(...)` instead of list allocations.
  - Bounded-memory single-pass `NdjsonTransport` (`maxLineBytes`, default 16 MiB) with noise tolerance for stray CLI stdout banners/logs.
  - Automatic `AcpCancelToken` listener cleanup to prevent closure retention on long-lived tokens.

## Quick Start

### Implementing an ACP Client & Agent (v1)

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
      InitializeResponse(protocolVersion: params.protocolVersion);

  @override
  Future<NewSessionResponse> sessionNew(
    NewSessionRequest params,
    AcpRequestContext context,
  ) async =>
      const NewSessionResponse(sessionId: 'sess-1');
}

Future<void> main() async {
  final (clientTransport, agentTransport) = MemoryTransport.createPair();
  final clientConn = AcpConnection(clientTransport);
  final agentConn = AcpConnection(agentTransport);

  registerAgentHandler(agentConn, MyAgent(AcpClientPeer(agentConn)));
  final agent = AcpAgentClient(clientConn);

  final init = await agent.initialize(
    const InitializeRequest(protocolVersion: 1),
  );
  print('Negotiated protocol v${init.protocolVersion}');

  await clientConn.close();
  await agentConn.close();
}
```

### Targeting ACP v2

```dart
import 'package:acp_sdk/v2.dart' as v2;
```

## Schema Sync & Code Generation

```bash
# 1. Sync all schema-v* tracks (stable + unstable) from upstream GitHub Releases
dart run tool/sync_schemas.dart

# 2. Regenerate all Dart models, unions, enums, RPC stubs, and docs reference
dart run tool/generate.dart
dart run tool/generate_docs.dart

# 3. Verify zero drift, formatting, strict analysis, and tests
dart run tool/generate.dart --check
dart run tool/generate_docs.dart --check
dart analyze --fatal-infos
dart test

# 4. Build the Jaspr static landing page & docs site
cd site && dart pub get && dart run tool/check_docs.dart && dart run jaspr_cli:jaspr build
```

## GitHub Actions Automation

- [`.github/workflows/sync-schema.yml`](https://github.com/SoFluffyOS/acp_sdk/blob/main/.github/workflows/sync-schema.yml) checks upstream GitHub Releases every 6 hours (and supports manual `workflow_dispatch` with an optional `--tag` override), regenerates all tracks and docs references, runs full analysis, tests, and `jaspr build`, and opens a Pull Request automatically when upstream schemas change.
- [`.github/workflows/ci.yml`](https://github.com/SoFluffyOS/acp_sdk/blob/main/.github/workflows/ci.yml) verifies generated-code and docs determinism (`--check`), formatting, strict static analysis, SDK tests, `dart pub publish --dry-run`, and the static Jaspr build on every push and PR.
- [`.github/workflows/deploy-docs.yml`](https://github.com/SoFluffyOS/acp_sdk/blob/main/.github/workflows/deploy-docs.yml) builds and deploys the Jaspr landing page & docs site (`site/build/jaspr`) to Cloudflare Pages at [agentclientprotocol.sofluffy.io](https://agentclientprotocol.sofluffy.io) automatically on push to `main`.
