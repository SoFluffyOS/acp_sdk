---
order: 2
---

# Safe Parsing & Performance

Real-world ACP agents evolve rapidly across versions and vendors. `acp_sdk` is built so unexpected wire payloads degrade gracefully instead of crashing your IDE or server.

## Honoring ACP Schema Deserialization Hints

The generator inspects every custom `x-deserialize-*` annotation in the upstream ACP JSON Schema:

| Schema Annotation | Generated Behavior |
| :--- | :--- |
| `x-deserialize-default-on-error` | Wraps field decoding so malformed optional values fall back to their default or `null` instead of rejecting the entire message. |
| `x-deserialize-default-on-null` | Treats explicit JSON `null` on non-nullable arrays/maps (e.g. `"mcpServers": null`) as `const []` / `const {}`. |
| `x-deserialize-skip-invalid-items` | Decodes array elements individually and drops only malformed items instead of failing the entire list (e.g. `ToolCallUpdate.content`). |

## Forward-Compatible Types

- **Extensible Enums (`extension type const`):** Both open and closed wire enums (`ToolKind`, `ToolCallStatus`, `ErrorCode`, `StopReason`, `SessionConfigOptionCategory`) compile to zero-cost `extension type` wrappers. Unknown future values are preserved verbatim (`value.isKnown == false`) and round-trip without loss.
- **Sealed Unions with `*Unknown` Fallbacks:** Every `sealed class` union (`ContentBlock`, `SessionUpdate`, `ToolCallContent`, `SessionConfigOption`, `CreateElicitationRequest`, etc.) includes a generated `*Unknown` variant carrying `rawJson` (and `discriminator` where applicable).
- **Lossless Extra Properties:** Every data model stores unrecognized keys in `extra` and re-emits them in `toJson()`.
- **Safe Numeric Coercion:** `AcpJson.expectDouble` widens JSON `int` to `double` without throwing `int is! double`; `AcpJson.expectInt` accepts exact whole-number `double`s (e.g. `42.0` -> `42`) while rejecting fractional values, `NaN`, and `Infinity`.
- **Structured Error Translation:** Missing or invalid genuinely required fields raise `AcpFormatException` with a JSONPath (e.g. `$.params.protocolVersion`), which `AcpConnection` automatically converts into a compliant JSON-RPC `-32602 Invalid params` response.

## Performance & Memory Architecture

- **Zero-copy map decoding:** `AcpJson.expectMap` returns `jsonDecode` maps directly with zero allocation (`identical`).
- **Zero-copy union delegation:** Tagged and composite unions invoke an internal `_fromMap(map, path, extraIgnore)` path on delegated models so discriminator keys never leak into `extra` and no intermediate map copy is allocated on hot streaming loops.
- **Zero-closure field readers:** Generated decoders pass canonicalized Dart tear-offs (`AcpJson.expectString`, `TextContent.fromJson`, `AcpJson.expectStringList`) instead of allocating per-field lambdas.
- **Zero-list `hashCode`:** Models with 19 or fewer fields use `Object.hash(...)` directly rather than allocating temporary lists.
