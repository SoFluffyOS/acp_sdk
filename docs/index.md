# acp_sdk

A zero-dependency, auto-generated Dart 3 SDK for the [Agent Client Protocol (ACP)](https://github.com/agentclientprotocol/agent-client-protocol) that stays continuously synchronized with every official upstream schema track.

## Design Goals

- **Always up to date:** GitHub Actions checks upstream schema releases every 6 hours, auto-discovers every `schema-v*` track (`v1`, `v2`, and future majors, both `stable` and `unstable`), regenerates typed Dart models and RPC stubs, validates with `dart analyze --fatal-infos` + `dart test`, and opens a PR.
- **Zero runtime dependencies:** Pure Dart SDK (`dart:async`, `dart:convert`, `dart:typed_data`). No `build_runner`, no `json_annotation`, no `freezed`, and zero pub dependency conflicts across Flutter, CLI, server, and Web/WASM apps.
- **Fault-tolerant & forward-compatible:** Honors every ACP schema hint (`x-deserialize-default-on-error`, `x-deserialize-default-on-null`, `x-deserialize-skip-invalid-items`), preserves unknown fields in `extra`, wraps extensible enums in zero-cost `extension type`s, and emits `*Unknown` variants on every `sealed class` union.
- **High-throughput & memory-safe:** Zero-copy `expectMap` + `_fromMap` union delegation, zero-closure function tear-offs, bounded-memory NDJSON line framing (`maxLineBytes`), and automatic `AcpCancelToken` listener cleanup.

## Where to Start

- [Installation](getting-started/installation.md) — Add `acp_sdk` and pick your schema track.
- [Quick Start](getting-started/quickstart.md) — Build a bidirectional ACP client and agent in minutes.
- [Transports & Connections](guides/transports.md) — Connect over stdio/NDJSON, processes, or custom streams.
- [Safe Parsing & Performance](guides/safe-parsing.md) — Understand forward compatibility and zero-copy fast paths.
- [Schema Tracks & CI Sync](guides/schema-tracks.md) — Work with v1, v1 unstable, v2, and automated CI sync.
- [Schema & RPC Reference](reference/index.md) — Auto-generated tables for every synced track.
