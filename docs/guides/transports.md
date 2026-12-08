---
order: 1
---

# Transports & Connections

`acp_sdk` decouples protocol models from byte transport so the core runtime stays free of `dart:io` and runs across Dart VM, Flutter, Web, and WASM.

## Spawning an Agent Subprocess (`stdio`)

Import `package:acp_sdk/stdio.dart` on native Dart VM / Flutter desktop platforms:

```dart
import 'dart:io';

import 'package:acp_sdk/stdio.dart';
import 'package:acp_sdk/v1.dart';

Future<void> connectToAgent() async {
  final process = await Process.start('my-acp-agent', const ['--acp']);
  final transport = createProcessTransport(
    process,
    onProtocolNoise: (line, error) {
      // Stray startup banners or debug logs written to stdout never crash
      // the active ACP session.
      stderr.writeln('[agent stdout noise] $line');
    },
  );

  final connection = AcpConnection(
    transport,
    defaultTimeout: const Duration(seconds: 60),
  );
  final agent = AcpAgentClient(connection);
  final init = await agent.initialize(const InitializeRequest(protocolVersion: 1));
  print('Connected to protocol v${init.protocolVersion}');

  await connection.close();
  process.kill();
}
```

## Bounded-Memory NDJSON Framing

`NdjsonTransport` performs single-pass byte-level `\n` (`0x0A`) framing directly on incoming `Uint8List` chunks:

- Safely handles arbitrary chunk boundaries and split multi-byte UTF-8 sequences.
- Enforces `maxLineBytes` (default **16 MiB**, configurable or `null` for unlimited) so a misbehaving subprocess emitting infinite non-newline bytes can never cause an OOM. Oversized lines are discarded cleanly and framing recovers on the very next `\n`.
- Serializes concurrent `send()` calls so JSON-RPC frames never interleave.

## Cancellation & Timeouts

Pass an `AcpCancelToken` or `timeout` to any generated RPC method:

```dart
final token = AcpCancelToken();
final future = agent.sessionPrompt(
  promptRequest,
  cancelToken: token,
  timeout: const Duration(minutes: 2),
);

// Propagates a standard `$/cancel_request` notification to the remote peer.
token.cancel();
```

When a request completes normally, `AcpConnection` automatically detaches its listener from `cancelToken` in `finally`, so reusing a session-level `AcpCancelToken` across thousands of requests retains zero closures.

## Custom Extension Methods

ACP allows vendor extensions prefixed with `_`. Handle or send them directly on `AcpConnection`:

```dart
final conn = AcpConnection(
  transport,
  onUnknownRequest: (method, params, context) async {
    if (method == '_vendor/ping') {
      return const {'pong': true};
    }
    throw AcpRpcException.methodNotFound(method);
  },
);
```
