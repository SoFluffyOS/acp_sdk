---
order: 3
---

# Schema Tracks & CI Sync

Upstream `agentclientprotocol/agent-client-protocol` publishes independent versioned schema releases (`schema-v1.x.x`, `schema-v2.0.0-beta.x`, and future major versions), each containing both stable and unstable schema + metadata assets.

## How Multi-Track Sync Works

1. `tool/sync_schemas.dart` queries the upstream GitHub Releases API, groups all non-draft `schema-v*` releases by major version, selects the highest semver per major track, downloads all available assets into `schemas/v<N>/`, and updates `schemas/manifest.json`.
2. `tool/generate.dart` reads `schemas/manifest.json` and generates isolated Dart libraries under `lib/src/generated/<track>/` plus public entrypoints (`lib/v1.dart`, `lib/v1_unstable.dart`, `lib/v2.dart`, `lib/v2_unstable.dart`, and `lib/acp_sdk.dart`).
3. `tool/generate_docs.dart` regenerates all Markdown API reference tables under `docs/reference/`, updates the landing page track cards, and refreshes `site/web/llms.txt`.

## Running Sync & Codegen Locally

```bash
# Sync latest releases for all major tracks (or pass --tag schema-v1.36.1)
dart run tool/sync_schemas.dart

# Regenerate Dart SDK + reference docs
dart run tool/generate.dart
dart run tool/generate_docs.dart

# Verify zero drift, formatting, strict lints, and tests
dart run tool/generate.dart --check
dart run tool/generate_docs.dart --check
dart analyze --fatal-infos
dart test
```

## GitHub Actions Automation

- **`.github/workflows/sync-schema.yml`** runs every 6 hours (and on manual `workflow_dispatch`), executes the full sync -> generate -> format -> analyze -> test pipeline, and opens or updates a pull request whenever upstream schemas change.
- **`.github/workflows/ci.yml`** verifies codegen and docs determinism, strict static analysis, SDK tests, and the static Jaspr docs build on every pull request.
- **`.github/workflows/deploy-docs.yml`** builds and deploys the Jaspr landing page and docs site to GitHub Pages on push to `main`.

Browse all currently synced tracks in the [Schema & RPC Reference](../reference/index.md).
