## 1.39.1

- Synced with upstream ACP schema releases: `v1`: `schema-v1.39.0` -> `schema-v1.39.1`, `v2`: `schema-v2.0.0-beta.8` -> `schema-v2.0.0-beta.9`.
- Regenerated the Dart models, unions, enums and typed RPC clients and handlers for the updated tracks.
- Unstable tracks can change incompatibly between upstream releases. Read the release notes before upgrading: [`schema-v1.39.1`](https://github.com/agentclientprotocol/agent-client-protocol/releases/tag/schema-v1.39.1), [`schema-v2.0.0-beta.9`](https://github.com/agentclientprotocol/agent-client-protocol/releases/tag/schema-v2.0.0-beta.9).

## 1.39.0

- Synced with upstream ACP `schema-v1.39.0` (`v1`, `v1_unstable`) and `schema-v2.0.0-beta.8` (`v2`, `v2_unstable`).
- `session/options` and the initial `configOptions` on session setup requests are now stable in `v1` and `v2`.
- Token usage (unstable): the new `token_usage` session update reports each model call, behind the `session.tokenUsage` client capability, and `UsageUpdate` carries a running `cumulativeUsage` split by model.
- **Breaking (`v1_unstable`):** `PromptResponse` no longer has `usage`. Read token counts from `token_usage` updates or `cumulativeUsage` instead.
- `QuotaPool` gains an optional `url` to a page about the pool's usage or limits.
- `v2_unstable` adds `session/rewind`, with the `SessionRewound` update and cursor rewind capabilities.
- Release notes: [`schema-v1.39.0`](https://github.com/agentclientprotocol/agent-client-protocol/releases/tag/schema-v1.39.0), [`schema-v2.0.0-beta.8`](https://github.com/agentclientprotocol/agent-client-protocol/releases/tag/schema-v2.0.0-beta.8).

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
