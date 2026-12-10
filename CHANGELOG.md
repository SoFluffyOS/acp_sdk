## 1.37.0

- Initial release of `acp_sdk`, version-aligned with upstream ACP `schema-v1.37.0`, with zero runtime dependencies.
- Tracks all official Agent Client Protocol (ACP) schema tracks simultaneously:
  - `v1` (`schema-v1.37.0`, stable)
  - `v1_unstable` (`schema-v1.37.0`, unstable)
  - `v2` (`schema-v2.0.0-beta.6`, stable)
  - `v2_unstable` (`schema-v2.0.0-beta.6`, unstable)
- Direct Dart 3 code generation (`tool/generate.dart`) with `extension type` open enums, `sealed class` unions with forward-compatible `Unknown` variants, lossless `extra` field preservation, and full support for ACP deserialization hints (`x-deserialize-default-on-error`, `x-deserialize-default-on-null`, `x-deserialize-skip-invalid-items`).
- Platform-agnostic JSON-RPC 2.0 runtime (`lib/runtime.dart`) and bounded-memory, noise-tolerant NDJSON transport (`NdjsonTransport`), plus optional `dart:io` stdio helpers (`lib/stdio.dart`).
- Automated GitHub Actions schema synchronization (`tool/sync_schemas.dart` + `.github/workflows/sync-schema.yml`) and static Jaspr docs site deployed to Cloudflare Pages (`https://agentclientprotocol.sofluffy.io`).
