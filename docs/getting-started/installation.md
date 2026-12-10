---
order: 1
---

# Installation

Add `acp_sdk` to your Dart or Flutter project with zero transitive runtime dependencies.

## Requirements

- Dart SDK `^3.8.0` (uses Dart 3 `sealed class`, `extension type`, and pattern matching).

## Add Dependency

In your `pubspec.yaml`:

```yaml
dependencies:
  acp_sdk: ^1.37.0
```

Or install from a local path or Git repository:

```yaml
dependencies:
  acp_sdk:
    path: ../acp_sdk
```

## Choose an Entrypoint

Every schema track is an independent Dart library with zero cross-imports, so Dart's AOT/WASM tree-shaker drops any track you do not import:

| Import | Contents |
| :--- | :--- |
| `package:acp_sdk/acp_sdk.dart` | Default stable track (`v1`) + platform-agnostic runtime |
| `package:acp_sdk/v1.dart` | ACP v1 stable models, enums, sealed unions, and RPC stubs |
| `package:acp_sdk/v1_unstable.dart` | ACP v1 unstable (includes experimental & proxy methods) |
| `package:acp_sdk/v2.dart` | ACP v2 stable models, unions, and RPC stubs |
| `package:acp_sdk/v2_unstable.dart` | ACP v2 unstable (includes experimental & proxy methods) |
| `package:acp_sdk/runtime.dart` | Shared JSON-RPC 2.0 connection, transports, and `AcpJson` only |
| `package:acp_sdk/stdio.dart` | Optional `dart:io` helpers for `stdin`/`stdout` and `Process` |

Next: [Quick Start](quickstart.md).
