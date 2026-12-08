---
order: 1
---

# Schema & RPC Reference

Generated from `agentclientprotocol/agent-client-protocol` schema releases. Every track is published as an independent Dart library entrypoint so unused tracks are completely tree-shaken from compiled binaries.

## Synced Schema Tracks

| Track | Release Tag | Protocol | Entrypoint | Definitions | RPC Methods | Reference |
| :--- | :--- | :---: | :--- | ---: | ---: | :--- |
| `v1` | `schema-v1.36.1` | v1 | `package:acp_sdk/v1.dart` | 209 | 27 | [ACP V1 Stable Reference](v1.md) |
| `v1_unstable` | `schema-v1.36.1` | v1 | `package:acp_sdk/v1_unstable.dart` | 282 | 42 | [ACP V1 Unstable Reference](v1-unstable.md) |
| `v2` | `schema-v2.0.0-beta.5` | v2 | `package:acp_sdk/v2.dart` | 220 | 20 | [ACP V2 Stable Reference](v2.md) |
| `v2_unstable` | `schema-v2.0.0-beta.5` | v2 | `package:acp_sdk/v2_unstable.dart` | 301 | 35 | [ACP V2 Unstable Reference](v2-unstable.md) |

## Regeneration

All files in this directory are kept up to date automatically by GitHub Actions (`.github/workflows/sync-schema.yml`). To regenerate locally:

```bash
dart run tool/sync_schemas.dart
dart run tool/generate.dart
dart run tool/generate_docs.dart
```
