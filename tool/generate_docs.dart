// Generates Markdown API/Schema reference docs (`docs/reference/*.md`),
// landing-page track metadata (`site/lib/landing/generated_tracks.g.dart`),
// and `site/web/llms.txt` directly from `schemas/manifest.json` and all synced
// ACP schema files.
//
// Usage:
//   dart run tool/generate_docs.dart
//   dart run tool/generate_docs.dart --check

import 'dart:convert';
import 'dart:io';

Future<void> main(List<String> args) async {
  final checkOnly = args.contains('--check');

  final manifestFile = File('schemas/manifest.json');
  if (!manifestFile.existsSync()) {
    stderr.writeln('Missing schemas/manifest.json');
    exitCode = 1;
    return;
  }

  final manifest =
      jsonDecode(manifestFile.readAsStringSync()) as Map<String, Object?>;
  final repo =
      (manifest['repository'] as String?) ??
      'agentclientprotocol/agent-client-protocol';
  final tracks =
      (manifest['tracks'] as Map<String, Object?>?) ?? <String, Object?>{};

  final variants = <_DocVariant>[];
  for (final entry in tracks.entries) {
    final trackKey = entry.key;
    final data = entry.value as Map<String, Object?>;
    final tag = data['tag'] as String;
    final major = (data['major'] as int?) ?? 1;

    for (final channel in const <String>['stable', 'unstable']) {
      final ch = data[channel] as Map<String, Object?>?;
      if (ch == null) continue;
      final schemaPath = ch['schema'] as String;
      final metaPath = ch['meta'] as String;
      final schema =
          jsonDecode(File(schemaPath).readAsStringSync())
              as Map<String, Object?>;
      final meta =
          jsonDecode(File(metaPath).readAsStringSync()) as Map<String, Object?>;

      final id = channel == 'stable' ? trackKey : '${trackKey}_unstable';
      final slug = channel == 'stable' ? trackKey : '$trackKey-unstable';
      final title = channel == 'stable'
          ? 'ACP ${trackKey.toUpperCase()} Stable Reference'
          : 'ACP ${trackKey.toUpperCase()} Unstable Reference';

      variants.add(
        _DocVariant(
          id: id,
          slug: slug,
          title: title,
          trackKey: trackKey,
          major: major,
          channel: channel,
          tag: tag,
          repo: repo,
          schema: schema,
          meta: meta,
        ),
      );
    }
  }

  final outputs = <String, String>{};
  outputs['docs/reference/index.md'] = _renderReferenceIndex(variants, repo);
  for (var i = 0; i < variants.length; i++) {
    final v = variants[i];
    outputs['docs/reference/${v.slug}.md'] = _renderVariantReference(
      v,
      order: i + 2,
    );
  }
  outputs['site/lib/landing/generated_tracks.g.dart'] =
      _renderLandingTracksDart(variants, repo);
  outputs['site/web/llms.txt'] = _renderLlmsTxt(variants);
  outputs['site/web/sitemap.xml'] = _renderSitemapXml(variants);

  if (checkOnly) {
    var drifted = false;
    for (final entry in outputs.entries) {
      final file = File(entry.key);
      if (!file.existsSync() || file.readAsStringSync() != entry.value) {
        stderr.writeln('Docs out of sync: ${entry.key}');
        drifted = true;
      }
    }
    if (drifted) {
      stderr.writeln(
        'Generated docs are out of date. Run: dart run tool/generate_docs.dart',
      );
      exitCode = 1;
    } else {
      stdout.writeln(
        'All ${outputs.length} generated doc artifacts are up to date.',
      );
    }
    return;
  }

  for (final entry in outputs.entries) {
    final file = File(entry.key);
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(entry.value);
  }

  stdout.writeln(
    'Generated ${outputs.length} doc artifacts across ${variants.length} tracks.',
  );
}

final class _DocVariant {
  const _DocVariant({
    required this.id,
    required this.slug,
    required this.title,
    required this.trackKey,
    required this.major,
    required this.channel,
    required this.tag,
    required this.repo,
    required this.schema,
    required this.meta,
  });

  final String id;
  final String slug;
  final String title;
  final String trackKey;
  final int major;
  final String channel;
  final String tag;
  final String repo;
  final Map<String, Object?> schema;
  final Map<String, Object?> meta;

  int get protocolVersion => (meta['version'] as int?) ?? major;

  Map<String, Object?> get defs =>
      (schema[r'$defs'] as Map<String, Object?>?) ?? const <String, Object?>{};

  int get agentMethodCount =>
      ((meta['agentMethods'] as Map<String, Object?>?) ??
              const <String, Object?>{})
          .length;

  int get clientMethodCount =>
      ((meta['clientMethods'] as Map<String, Object?>?) ??
              const <String, Object?>{})
          .length;

  int get proxyMethodCount =>
      ((meta['proxyMethods'] as Map<String, Object?>?) ??
              const <String, Object?>{})
          .length;

  int get totalMethods =>
      agentMethodCount +
      clientMethodCount +
      proxyMethodCount +
      ((meta['protocolMethods'] as Map<String, Object?>?) ??
              const <String, Object?>{})
          .length;
}

String _renderReferenceIndex(List<_DocVariant> variants, String repo) {
  final buf = StringBuffer();
  buf.writeln('---');
  buf.writeln('order: 1');
  buf.writeln('---');
  buf.writeln();
  buf.writeln('# Schema & RPC Reference');
  buf.writeln();
  buf.writeln(
    'Generated from `$repo` schema releases. Every track is published as an '
    'independent Dart library entrypoint so unused tracks are completely '
    'tree-shaken from compiled binaries.',
  );
  buf.writeln();
  buf.writeln('## Synced Schema Tracks');
  buf.writeln();
  buf.writeln(
    '| Track | Release Tag | Protocol | Entrypoint | Definitions | RPC Methods | Reference |',
  );
  buf.writeln('| :--- | :--- | :---: | :--- | ---: | ---: | :--- |');
  for (final v in variants) {
    buf.writeln(
      '| `${v.id}` | `${v.tag}` | v${v.protocolVersion} | '
      '`package:acp_sdk/${v.id}.dart` | ${v.defs.length} | '
      '${v.totalMethods} | [${v.title}](${v.slug}.md) |',
    );
  }
  buf.writeln();
  buf.writeln('## Regeneration');
  buf.writeln();
  buf.writeln(
    'All files in this directory are kept up to date automatically by '
    'GitHub Actions (`.github/workflows/sync-schema.yml`). To regenerate locally:',
  );
  buf.writeln();
  buf.writeln('```bash');
  buf.writeln('dart run tool/sync_schemas.dart');
  buf.writeln('dart run tool/generate.dart');
  buf.writeln('dart run tool/generate_docs.dart');
  buf.writeln('```');
  return buf.toString();
}

String _renderVariantReference(_DocVariant v, {required int order}) {
  final buf = StringBuffer();
  buf.writeln('---');
  buf.writeln('order: $order');
  buf.writeln('---');
  buf.writeln();
  buf.writeln('# ${v.title}');
  buf.writeln();
  buf.writeln(
    'Generated from `${v.repo}` release `${v.tag}` (${v.channel} channel, '
    'wire protocol `v${v.protocolVersion}`).',
  );
  buf.writeln();
  buf.writeln('```dart');
  buf.writeln("import 'package:acp_sdk/${v.id}.dart';");
  buf.writeln('```');
  buf.writeln();

  // Track summary metrics
  buf.writeln('## Track Metadata');
  buf.writeln();
  buf.writeln('- **Track ID:** `${v.id}`');
  buf.writeln('- **Upstream tag:** `${v.tag}`');
  buf.writeln('- **Protocol version:** `${v.protocolVersion}`');
  buf.writeln('- **Schema definitions:** `${v.defs.length}`');
  buf.writeln('- **RPC methods:** `${v.totalMethods}`');
  buf.writeln();

  // RPC Methods tables
  _writeMethodTable(
    buf,
    heading: 'Agent Methods (`AcpAgentClient` / `AcpAgentHandler`)',
    methods: v.meta['agentMethods'] as Map<String, Object?>?,
  );
  _writeMethodTable(
    buf,
    heading: 'Client Methods (`AcpClientPeer` / `AcpClientHandler`)',
    methods: v.meta['clientMethods'] as Map<String, Object?>?,
  );
  _writeMethodTable(
    buf,
    heading: 'Proxy Methods (`AcpProxyClient` / `AcpProxyHandler`)',
    methods: v.meta['proxyMethods'] as Map<String, Object?>?,
  );
  _writeMethodTable(
    buf,
    heading: 'Protocol Methods (`AcpProtocolMethods`)',
    methods: v.meta['protocolMethods'] as Map<String, Object?>?,
  );

  // Categorize definitions
  final enums = <String, Map<String, Object?>>{};
  final unions = <String, Map<String, Object?>>{};
  final objects = <String, Map<String, Object?>>{};
  final aliases = <String, Map<String, Object?>>{};

  final sortedNames = v.defs.keys.toList()..sort();
  for (final name in sortedNames) {
    final raw = v.defs[name];
    if (raw is! Map<String, Object?>) {
      aliases[name] = const <String, Object?>{};
      continue;
    }
    final branches = (raw['oneOf'] ?? raw['anyOf']) as List<Object?>?;
    if (branches != null && branches.isNotEmpty) {
      final branchMaps = branches.whereType<Map<String, Object?>>().toList();
      final isEnum =
          !raw.containsKey('properties') &&
          branchMaps.any((b) => b['const'] is String || b['const'] is int) &&
          branchMaps.every(
            (b) =>
                b.containsKey('const') ||
                ((b['type'] == 'string' || b['type'] == 'integer') &&
                    !b.containsKey('properties')),
          );
      if (isEnum) {
        enums[name] = raw;
      } else {
        unions[name] = raw;
      }
    } else if (raw.containsKey('properties')) {
      objects[name] = raw;
    } else {
      aliases[name] = raw;
    }
  }

  // Enums
  if (enums.isNotEmpty) {
    buf.writeln('## Extensible Enums (${enums.length})');
    buf.writeln();
    buf.writeln(
      'Generated as zero-cost Dart `extension type const` wrappers. Unknown '
      'wire values are accepted and round-tripped losslessly.',
    );
    buf.writeln();
    buf.writeln('| Type | Known Wire Values | Summary |');
    buf.writeln('| :--- | :--- | :--- |');
    for (final entry in enums.entries) {
      final branches = ((entry.value['oneOf'] ?? entry.value['anyOf']) as List)
          .whereType<Map<String, Object?>>();
      final consts = branches
          .where((b) => b.containsKey('const'))
          .map((b) => '`${b['const']}`')
          .take(8)
          .join(', ');
      final totalConsts = branches.where((b) => b.containsKey('const')).length;
      final valuesCol = totalConsts > 8
          ? '$consts, … ($totalConsts total)'
          : consts;
      buf.writeln(
        '| `${entry.key}` | $valuesCol | ${_firstSentence(entry.value['description'] as String?)} |',
      );
    }
    buf.writeln();
  }

  // Sealed Unions
  if (unions.isNotEmpty) {
    buf.writeln('## Sealed Unions (${unions.length})');
    buf.writeln();
    buf.writeln(
      'Generated as Dart 3 `sealed class` hierarchies with a forward-compatible '
      '`*Unknown` fallback variant for unrecognized wire shapes.',
    );
    buf.writeln();
    buf.writeln('| Type | Variants | Summary |');
    buf.writeln('| :--- | :---: | :--- |');
    for (final entry in unions.entries) {
      final branches = ((entry.value['oneOf'] ?? entry.value['anyOf']) as List)
          .whereType<Map<String, Object?>>()
          .length;
      buf.writeln(
        '| `${entry.key}` | $branches | ${_firstSentence(entry.value['description'] as String?)} |',
      );
    }
    buf.writeln();
  }

  // Objects
  if (objects.isNotEmpty) {
    buf.writeln('## Data Models (${objects.length})');
    buf.writeln();
    buf.writeln(
      'Immutable Dart classes preserving unknown JSON fields in `extra` and '
      'honoring `x-deserialize-*` schema hints.',
    );
    buf.writeln();
    buf.writeln('| Model | Required Fields | Total Fields | Summary |');
    buf.writeln('| :--- | :---: | :---: | :--- |');
    for (final entry in objects.entries) {
      final props =
          (entry.value['properties'] as Map<String, Object?>?) ?? const {};
      final req = (entry.value['required'] as List?)?.length ?? 0;
      buf.writeln(
        '| `${entry.key}` | $req | ${props.length} | ${_firstSentence(entry.value['description'] as String?)} |',
      );
    }
    buf.writeln();
  }

  // Aliases
  if (aliases.isNotEmpty) {
    buf.writeln('## Type Aliases (${aliases.length})');
    buf.writeln();
    buf.writeln('| Alias | Underlying Type | Summary |');
    buf.writeln('| :--- | :--- | :--- |');
    for (final entry in aliases.entries) {
      final underlying = _describeAliasTarget(entry.value);
      buf.writeln(
        '| `${entry.key}` | `$underlying` | ${_firstSentence(entry.value['description'] as String?)} |',
      );
    }
    buf.writeln();
  }

  return buf.toString();
}

void _writeMethodTable(
  StringBuffer buf, {
  required String heading,
  required Map<String, Object?>? methods,
}) {
  if (methods == null || methods.isEmpty) return;
  buf.writeln('## $heading');
  buf.writeln();
  buf.writeln('| Constant Key | Wire Method |');
  buf.writeln('| :--- | :--- |');
  for (final entry in methods.entries) {
    buf.writeln('| `${entry.key}` | `${entry.value}` |');
  }
  buf.writeln();
}

String _describeAliasTarget(Map<String, Object?> s) {
  final allOf = s['allOf'];
  if (allOf is List && allOf.length == 1 && allOf.first is Map) {
    final ref = (allOf.first as Map)[r'$ref'];
    if (ref is String) return ref.split('/').last;
  }
  final t = s['type'];
  return switch (t) {
    'string' => 'String',
    'integer' => 'int',
    'number' => 'double',
    'boolean' => 'bool',
    'object' => 'Map<String, Object?>',
    'array' => 'List<Object?>',
    _ => 'Object?',
  };
}

String _firstSentence(String? doc) {
  if (doc == null || doc.trim().isEmpty) return '—';
  final cleaned = doc
      .replaceAll('\r\n', '\n')
      .split('\n\n')
      .first
      .replaceAll('\n', ' ')
      .replaceAll('|', r'\|')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (cleaned.length <= 130) return cleaned;
  final cut = cleaned.substring(0, 128);
  final space = cut.lastIndexOf(' ');
  return '${cut.substring(0, space > 40 ? space : cut.length)}…';
}

String _renderLandingTracksDart(List<_DocVariant> variants, String repo) {
  final buf = StringBuffer();
  buf.writeln('// GENERATED CODE - DO NOT MODIFY BY HAND.');
  buf.writeln(
    '// Generated by tool/generate_docs.dart from schemas/manifest.json',
  );
  buf.writeln();
  buf.writeln('/// Metadata for a single generated ACP schema track.');
  buf.writeln('final class TrackSummary {');
  buf.writeln('  const TrackSummary({');
  buf.writeln('    required this.id,');
  buf.writeln('    required this.slug,');
  buf.writeln('    required this.label,');
  buf.writeln('    required this.channel,');
  buf.writeln('    required this.tag,');
  buf.writeln('    required this.protocolVersion,');
  buf.writeln('    required this.definitionCount,');
  buf.writeln('    required this.methodCount,');
  buf.writeln('  });');
  buf.writeln();
  buf.writeln('  final String id;');
  buf.writeln('  final String slug;');
  buf.writeln('  final String label;');
  buf.writeln('  final String channel;');
  buf.writeln('  final String tag;');
  buf.writeln('  final int protocolVersion;');
  buf.writeln('  final int definitionCount;');
  buf.writeln('  final int methodCount;');
  buf.writeln();
  buf.writeln("  String get importUri => 'package:acp_sdk/\$id.dart';");
  buf.writeln("  String get docsHref => '/docs/reference/\$slug';");
  buf.writeln('}');
  buf.writeln();
  buf.writeln("const String upstreamRepository = '$repo';");
  buf.writeln();
  buf.writeln('const List<TrackSummary> syncedTracks = <TrackSummary>[');
  for (final v in variants) {
    final label = v.channel == 'stable'
        ? 'ACP ${v.trackKey.toUpperCase()} Stable'
        : 'ACP ${v.trackKey.toUpperCase()} Unstable';
    buf.writeln('  TrackSummary(');
    buf.writeln("    id: '${v.id}',");
    buf.writeln("    slug: '${v.slug}',");
    buf.writeln("    label: '$label',");
    buf.writeln("    channel: '${v.channel}',");
    buf.writeln("    tag: '${v.tag}',");
    buf.writeln('    protocolVersion: ${v.protocolVersion},');
    buf.writeln('    definitionCount: ${v.defs.length},');
    buf.writeln('    methodCount: ${v.totalMethods},');
    buf.writeln('  ),');
  }
  buf.writeln('];');
  return buf.toString();
}

const String _siteOrigin = 'https://agentclientprotocol.sofluffy.io';

String _renderLlmsTxt(List<_DocVariant> variants) {
  final buf = StringBuffer();
  buf.writeln('# acp_sdk');
  buf.writeln();
  buf.writeln(
    '> Auto-generated, zero-dependency Dart 3 SDK for the Agent Client Protocol '
    '(ACP) tracking every official upstream schema track with fault-tolerant, '
    'forward-compatible parsing and bounded-memory JSON-RPC 2.0 transports.',
  );
  buf.writeln();
  buf.writeln('## Guides');
  buf.writeln();
  buf.writeln(
    '- [Overview]($_siteOrigin/docs): Package architecture and core principles',
  );
  buf.writeln(
    '- [Installation]($_siteOrigin/docs/getting-started/installation): Add acp_sdk and choose a track',
  );
  buf.writeln(
    '- [Quick Start]($_siteOrigin/docs/getting-started/quickstart): Build a bidirectional ACP client and agent',
  );
  buf.writeln(
    '- [Transports & Connections]($_siteOrigin/docs/guides/transports): Bounded NDJSON stdio, memory transport, cancellation',
  );
  buf.writeln(
    '- [Safe Parsing & Performance]($_siteOrigin/docs/guides/safe-parsing): Forward compatibility, x-deserialize hints, zero-copy fast paths',
  );
  buf.writeln(
    '- [Schema Tracks & CI Sync]($_siteOrigin/docs/guides/schema-tracks): Multi-track entrypoints and GitHub Actions automation',
  );
  buf.writeln();
  buf.writeln('## Auto-Generated Schema & RPC References');
  buf.writeln();
  buf.writeln(
    '- [Reference Overview]($_siteOrigin/docs/reference): Summary of all synced schema tracks',
  );
  for (final v in variants) {
    buf.writeln(
      '- [${v.title}]($_siteOrigin/docs/reference/${v.slug}): `${v.tag}` '
      '(${v.defs.length} definitions, ${v.totalMethods} RPC methods)',
    );
  }
  return buf.toString();
}

String _renderSitemapXml(List<_DocVariant> variants) {
  final routes = <String>[
    '/',
    '/docs',
    '/docs/getting-started/installation',
    '/docs/getting-started/quickstart',
    '/docs/guides/transports',
    '/docs/guides/safe-parsing',
    '/docs/guides/schema-tracks',
    '/docs/reference',
    for (final v in variants) '/docs/reference/${v.slug}',
  ];
  final buf = StringBuffer();
  buf.writeln('<?xml version="1.0" encoding="UTF-8"?>');
  buf.writeln('<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">');
  for (final route in routes) {
    final loc = route == '/' ? '$_siteOrigin/' : '$_siteOrigin$route';
    buf.writeln('  <url><loc>$loc</loc></url>');
  }
  buf.writeln('</urlset>');
  return buf.toString();
}
