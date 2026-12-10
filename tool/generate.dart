// Zero-dependency Dart 3 code generator for all Agent Client Protocol (ACP)
// schema tracks listed in `schemas/manifest.json`.
//
// Usage:
//   dart run tool/generate.dart
//   dart run tool/generate.dart --check

import 'dart:convert';
import 'dart:io';

// Dart keywords & reserved/built-in identifiers that cannot be used as plain
// member or parameter names without escaping.
const Set<String> _dartKeywords = <String>{
  'abstract',
  'as',
  'assert',
  'async',
  'await',
  'base',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'covariant',
  'default',
  'deferred',
  'do',
  'dynamic',
  'else',
  'enum',
  'export',
  'extends',
  'extension',
  'external',
  'factory',
  'false',
  'final',
  'finally',
  'for',
  'Function',
  'get',
  'hide',
  'if',
  'implements',
  'import',
  'in',
  'interface',
  'is',
  'late',
  'library',
  'mixin',
  'new',
  'null',
  'of',
  'on',
  'operator',
  'override',
  'part',
  'required',
  'rethrow',
  'return',
  'sealed',
  'set',
  'show',
  'static',
  'super',
  'switch',
  'sync',
  'this',
  'throw',
  'true',
  'try',
  'type',
  'typedef',
  'var',
  'void',
  'when',
  'while',
  'with',
  'yield',
  // Object members we must not collide with on generated classes:
  'hashCode',
  'runtimeType',
  'toString',
  'noSuchMethod',
  'toJson',
  'copyWith',
};

Future<void> main(List<String> args) async {
  final checkOnly = args.contains('--check');
  final skipFormat = args.contains('--no-format');

  final manifestFile = File('schemas/manifest.json');
  if (!manifestFile.existsSync()) {
    stderr.writeln(
      'Missing schemas/manifest.json. Run tool/sync_schemas.dart first.',
    );
    exitCode = 1;
    return;
  }

  final manifest =
      jsonDecode(manifestFile.readAsStringSync()) as Map<String, Object?>;
  final repo =
      (manifest['repository'] as String?) ??
      'agentclientprotocol/agent-client-protocol';
  final defaultTrack = (manifest['defaultTrack'] as String?) ?? 'v1';
  final tracks =
      (manifest['tracks'] as Map<String, Object?>?) ?? <String, Object?>{};

  final generatedFiles = <String, String>{};
  final generatedVariants = <_TrackVariant>[];

  for (final entry in tracks.entries) {
    final trackKey = entry.key;
    final trackData = entry.value as Map<String, Object?>;
    final tag = trackData['tag'] as String;

    for (final channel in const <String>['stable', 'unstable']) {
      final channelData = trackData[channel] as Map<String, Object?>?;
      if (channelData == null) continue;
      final schemaPath = channelData['schema'] as String;
      final metaPath = channelData['meta'] as String;
      final variantId = channel == 'stable' ? trackKey : '${trackKey}_unstable';
      generatedVariants.add(
        _TrackVariant(
          id: variantId,
          trackKey: trackKey,
          channel: channel,
          tag: tag,
          repo: repo,
          schemaPath: schemaPath,
          metaPath: metaPath,
        ),
      );
    }
  }

  for (final variant in generatedVariants) {
    final schemaJson =
        jsonDecode(File(variant.schemaPath).readAsStringSync())
            as Map<String, Object?>;
    final metaJson =
        jsonDecode(File(variant.metaPath).readAsStringSync())
            as Map<String, Object?>;

    final generator = _SchemaGenerator(
      variant: variant,
      schema: schemaJson,
      meta: metaJson,
    );

    final schemaCode = generator.generateSchemaFile();
    final rpcCode = generator.generateRpcFile();

    generatedFiles['lib/src/generated/${variant.id}/schema.g.dart'] =
        schemaCode;
    generatedFiles['lib/src/generated/${variant.id}/rpc.g.dart'] = rpcCode;
    generatedFiles['lib/${variant.id}.dart'] = _generateTrackEntrypoint(
      variant,
    );
  }

  final defaultVariant = generatedVariants.firstWhere(
    (v) => v.id == defaultTrack,
    orElse: () => generatedVariants.first,
  );
  generatedFiles['lib/acp_sdk.dart'] = _generateDefaultEntrypoint(
    defaultVariant,
  );

  if (checkOnly) {
    final tempDir = Directory.systemTemp.createTempSync('acp_sdk_gen_check_');
    try {
      for (final entry in generatedFiles.entries) {
        final tempFile = File('${tempDir.path}/${entry.key}');
        tempFile.parent.createSync(recursive: true);
        tempFile.writeAsStringSync(entry.value);
      }
      if (!skipFormat) {
        await _runDartFormat(
          generatedFiles.keys.map((p) => '${tempDir.path}/$p').toList(),
        );
      }
      var drifted = false;
      for (final path in generatedFiles.keys) {
        final expected = File('${tempDir.path}/$path').readAsStringSync();
        final actualFile = File(path);
        if (!actualFile.existsSync() ||
            actualFile.readAsStringSync() != expected) {
          stderr.writeln('Out of sync: $path');
          drifted = true;
        }
      }
      if (drifted) {
        stderr.writeln(
          'Generated files are out of date. Run: dart run tool/generate.dart',
        );
        exitCode = 1;
      } else {
        stdout.writeln(
          'All ${generatedFiles.length} generated files across ${generatedVariants.length} tracks are up to date.',
        );
      }
    } finally {
      tempDir.deleteSync(recursive: true);
    }
    return;
  }

  for (final entry in generatedFiles.entries) {
    final file = File(entry.key);
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(entry.value);
  }

  if (!skipFormat) {
    await _runDartFormat(generatedFiles.keys.toList());
  }

  stdout.writeln(
    'Generated ${generatedFiles.length} files across ${generatedVariants.length} tracks '
    '(${generatedVariants.map((v) => '${v.id}@${v.tag}').join(', ')}).',
  );
}

Future<void> _runDartFormat(List<String> paths) async {
  final result = await Process.run(Platform.resolvedExecutable, <String>[
    'format',
    ...paths,
  ]);
  if (result.exitCode != 0) {
    stderr.writeln('dart format failed:\n${result.stderr}');
    throw ProcessException(
      Platform.resolvedExecutable,
      <String>['format', ...paths],
      '${result.stderr}',
      result.exitCode,
    );
  }
}

String _generateTrackEntrypoint(_TrackVariant variant) {
  return '''
// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source: ${variant.repo} @ ${variant.tag} (${variant.channel})

/// Agent Client Protocol (ACP) SDK entrypoint for track `${variant.id}`
/// (${variant.tag}, ${variant.channel}).
library;

export 'runtime.dart';
export 'src/generated/${variant.id}/rpc.g.dart';
export 'src/generated/${variant.id}/schema.g.dart';
''';
}

String _generateDefaultEntrypoint(_TrackVariant defaultVariant) {
  return '''
// GENERATED CODE - DO NOT MODIFY BY HAND.
// Default track: ${defaultVariant.id} (${defaultVariant.tag})

/// Agent Client Protocol (ACP) Dart SDK.
///
/// Re-exports the shared zero-dependency `runtime.dart` along with the default
/// stable protocol track (`${defaultVariant.id}`, `${defaultVariant.tag}`).
///
/// To target a specific protocol version or unstable features, import the
/// corresponding track entrypoint directly:
/// - `package:acp_sdk/v1.dart`
/// - `package:acp_sdk/v1_unstable.dart`
/// - `package:acp_sdk/v2.dart`
/// - `package:acp_sdk/v2_unstable.dart`
library;

export 'runtime.dart';
export 'src/generated/${defaultVariant.id}/rpc.g.dart';
export 'src/generated/${defaultVariant.id}/schema.g.dart';
''';
}

final class _TrackVariant {
  const _TrackVariant({
    required this.id,
    required this.trackKey,
    required this.channel,
    required this.tag,
    required this.repo,
    required this.schemaPath,
    required this.metaPath,
  });

  final String id;
  final String trackKey;
  final String channel;
  final String tag;
  final String repo;
  final String schemaPath;
  final String metaPath;
}

enum _DefKind {
  stringEnum,
  intEnum,
  typedefAlias,
  plainObject,
  taggedUnion,
  untaggedUnion,
}

final class _FieldSpec {
  const _FieldSpec({
    required this.wireName,
    required this.dartName,
    required this.typeExpr,
    required this.baseTypeExpr,
    required this.isNullable,
    required this.isRequired,
    required this.hasDefault,
    required this.defaultExpr,
    required this.defaultOnNull,
    required this.defaultOnError,
    required this.skipInvalidItems,
    required this.parseExprBuilder,
    required this.parseTearoff,
    required this.toJsonExprBuilder,
    required this.description,
    required this.isConstTag,
    required this.constTagLiteral,
  });

  final String wireName;
  final String dartName;
  final String typeExpr;
  final String baseTypeExpr;
  final bool isNullable;
  final bool isRequired;
  final bool hasDefault;
  final String? defaultExpr;
  final bool defaultOnNull;
  final bool defaultOnError;
  final bool skipInvalidItems;
  final String Function(String valueExpr, String pathExpr) parseExprBuilder;
  final String? parseTearoff;
  final String Function(String valueExpr) toJsonExprBuilder;
  final String? description;
  final bool isConstTag;
  final String? constTagLiteral;
}

final class _TypeInfo {
  const _TypeInfo({
    required this.dartType,
    required this.isNullable,
    required this.parseExpr,
    required this.toJsonExpr,
    this.parseTearoff,
    this.refName,
    this.isList = false,
    this.listItemType,
    this.isMap = false,
    this.mapValueType,
    this.isPrimitive = false,
  });

  final String dartType;
  final bool isNullable;
  final String Function(String valueExpr, String pathExpr) parseExpr;
  final String? parseTearoff;
  final String Function(String valueExpr) toJsonExpr;
  final String? refName;
  final bool isList;
  final String? listItemType;
  final bool isMap;
  final String? mapValueType;
  final bool isPrimitive;

  String get nonNullDartType {
    if (dartType == 'Object?') return 'Object?';
    return dartType.endsWith('?')
        ? dartType.substring(0, dartType.length - 1)
        : dartType;
  }
}

final class _SchemaGenerator {
  _SchemaGenerator({
    required this.variant,
    required this.schema,
    required this.meta,
  }) : defs =
           ((schema[r'$defs'] as Map<String, Object?>?) ??
           <String, Object?>{}) {
    _classifyAllDefs();
  }

  final _TrackVariant variant;
  final Map<String, Object?> schema;
  final Map<String, Object?> meta;
  final Map<String, Object?> defs;

  final Map<String, _DefKind> defKinds = <String, _DefKind>{};
  final Map<String, String> typedefTargets = <String, String>{};
  final Map<String, bool> objectHasAllDefaultedFields = <String, bool>{};

  void _classifyAllDefs() {
    // First pass: classify every $def cleanly.
    for (final entry in defs.entries) {
      final name = entry.key;
      final raw = entry.value;
      if (raw is! Map<String, Object?>) {
        defKinds[name] = _DefKind.typedefAlias;
        typedefTargets[name] = 'Object?';
        continue;
      }

      if (_isEmptyOpaqueSchema(raw)) {
        defKinds[name] = _DefKind.typedefAlias;
        typedefTargets[name] = 'Object?';
        continue;
      }

      final allOfRef = _extractSingleAllOfRef(raw);
      if (allOfRef != null &&
          !raw.containsKey('properties') &&
          !raw.containsKey('oneOf') &&
          !raw.containsKey('anyOf')) {
        defKinds[name] = _DefKind.typedefAlias;
        typedefTargets[name] = allOfRef;
        continue;
      }

      final branches = _getUnionBranches(raw);
      if (branches != null) {
        if (!raw.containsKey('properties') && _isStringEnumBranches(branches)) {
          defKinds[name] = _DefKind.stringEnum;
          continue;
        }
        if (!raw.containsKey('properties') && _isIntEnumBranches(branches)) {
          defKinds[name] = _DefKind.intEnum;
          continue;
        }
        if (_detectDiscriminatorKey(raw, branches) != null) {
          defKinds[name] = _DefKind.taggedUnion;
          continue;
        }
        defKinds[name] = _DefKind.untaggedUnion;
        continue;
      }

      if (raw.containsKey('properties') || raw['type'] == 'object') {
        if (raw.containsKey('properties')) {
          defKinds[name] = _DefKind.plainObject;
          continue;
        }
        defKinds[name] = _DefKind.typedefAlias;
        typedefTargets[name] = 'Map<String, Object?>';
        continue;
      }

      // Scalar / primitive alias (e.g., SessionId -> String, ProtocolVersion -> int)
      defKinds[name] = _DefKind.typedefAlias;
      typedefTargets[name] = _primitiveTypeForSchema(raw);
    }

    // Second pass: determine which plain objects can be instantiated with `const Foo()`.
    for (final entry in defs.entries) {
      final name = entry.key;
      if (defKinds[name] != _DefKind.plainObject) continue;
      final raw = entry.value as Map<String, Object?>;
      final requiredSet = _stringSet(raw['required']);
      final props =
          (raw['properties'] as Map<String, Object?>?) ?? <String, Object?>{};
      var allDefaultable = true;
      for (final reqKey in requiredSet) {
        final propSchema = props[reqKey];
        if (propSchema is! Map<String, Object?>) {
          allDefaultable = false;
          break;
        }
        final hasDefault =
            propSchema.containsKey('default') ||
            propSchema['x-deserialize-default-on-null'] == true;
        if (!hasDefault) {
          allDefaultable = false;
          break;
        }
      }
      objectHasAllDefaultedFields[name] = allDefaultable;
    }
  }

  String generateSchemaFile() {
    final buf = StringBuffer();
    buf.writeln('// GENERATED CODE - DO NOT MODIFY BY HAND.');
    buf.writeln(
      '// Source: ${variant.repo} @ ${variant.tag} (${variant.channel})',
    );
    buf.writeln(
      '// ignore_for_file: lines_longer_than_80_chars, unused_element,',
    );
    buf.writeln('// ignore_for_file: unnecessary_cast, avoid_catching_errors,');
    buf.writeln(
      '// ignore_for_file: prefer_const_constructors, non_constant_identifier_names,',
    );
    buf.writeln(
      '// ignore_for_file: unnecessary_lambdas, use_null_aware_elements',
    );
    buf.writeln();
    buf.writeln('library;');
    buf.writeln();
    buf.writeln("import '../../runtime/exceptions.dart';");
    buf.writeln("import '../../runtime/json_utils.dart';");
    buf.writeln();

    final sortedNames = defs.keys.toList()..sort();
    for (final name in sortedNames) {
      final raw = defs[name];
      final schemaMap = raw is Map<String, Object?> ? raw : <String, Object?>{};
      final kind = defKinds[name]!;

      switch (kind) {
        case _DefKind.typedefAlias:
          _emitTypedef(buf, name, schemaMap, typedefTargets[name]!);
        case _DefKind.stringEnum:
          _emitStringEnum(buf, name, schemaMap);
        case _DefKind.intEnum:
          _emitIntEnum(buf, name, schemaMap);
        case _DefKind.plainObject:
          _emitPlainObject(buf, name, schemaMap);
        case _DefKind.taggedUnion:
          _emitTaggedUnion(buf, name, schemaMap);
        case _DefKind.untaggedUnion:
          _emitUntaggedUnion(buf, name, schemaMap);
      }
      buf.writeln();
    }

    return buf.toString();
  }

  void _emitTypedef(
    StringBuffer buf,
    String name,
    Map<String, Object?> schemaMap,
    String target,
  ) {
    _emitDocComment(buf, schemaMap['description'] as String?);
    buf.writeln('typedef $name = $target;');
  }

  void _emitStringEnum(
    StringBuffer buf,
    String name,
    Map<String, Object?> schemaMap,
  ) {
    final branches = _getUnionBranches(schemaMap)!;
    _emitDocComment(buf, schemaMap['description'] as String?);
    buf.writeln('extension type const $name(String value) {');
    buf.writeln(
      '  factory $name.fromJson(Object? json, [String path = r\'\$\']) =>',
    );
    buf.writeln('      $name(AcpJson.expectString(json, path));');
    buf.writeln();

    final constNames = <String>[];
    final usedNames = <String>{
      'value',
      'values',
      'isKnown',
      'fromJson',
      'toJson',
    };

    for (final branch in branches) {
      final c = branch['const'];
      if (c is! String) continue;
      final dartConst = _uniqueName(
        _toCamelCase(c, isEnumMember: true),
        usedNames,
      );
      constNames.add(dartConst);
      _emitDocComment(buf, branch['description'] as String?, indent: '  ');
      buf.writeln(
        '  static const $name $dartConst = $name(${_dartStringLiteral(c)});',
      );
    }

    buf.writeln();
    buf.writeln('  /// All specification-defined values for [$name].');
    buf.writeln('  static const List<$name> values = <$name>[');
    for (final c in constNames) {
      buf.writeln('    $c,');
    }
    buf.writeln('  ];');
    buf.writeln();
    buf.writeln(
      '  /// Whether this value is one of the specification-defined constants.',
    );
    buf.writeln('  bool get isKnown => values.contains(this);');
    buf.writeln();
    buf.writeln('  String toJson() => value;');
    buf.writeln('}');
  }

  void _emitIntEnum(
    StringBuffer buf,
    String name,
    Map<String, Object?> schemaMap,
  ) {
    final branches = _getUnionBranches(schemaMap)!;
    _emitDocComment(buf, schemaMap['description'] as String?);
    buf.writeln('extension type const $name(int value) {');
    buf.writeln(
      '  factory $name.fromJson(Object? json, [String path = r\'\$\']) =>',
    );
    buf.writeln('      $name(AcpJson.expectInt(json, path));');
    buf.writeln();

    final constNames = <String>[];
    final usedNames = <String>{
      'value',
      'values',
      'isKnown',
      'fromJson',
      'toJson',
    };

    for (final branch in branches) {
      final c = branch['const'];
      if (c is! int) continue;
      final title = branch['title'] as String?;
      final rawName = title ?? 'code_${c < 0 ? 'neg_${-c}' : '$c'}';
      final dartConst = _uniqueName(
        _toCamelCase(rawName, isEnumMember: true),
        usedNames,
      );
      constNames.add(dartConst);
      _emitDocComment(buf, branch['description'] as String?, indent: '  ');
      buf.writeln('  static const $name $dartConst = $name($c);');
    }

    buf.writeln();
    buf.writeln('  /// All specification-defined values for [$name].');
    buf.writeln('  static const List<$name> values = <$name>[');
    for (final c in constNames) {
      buf.writeln('    $c,');
    }
    buf.writeln('  ];');
    buf.writeln();
    buf.writeln(
      '  /// Whether this value is one of the specification-defined constants.',
    );
    buf.writeln('  bool get isKnown => values.contains(this);');
    buf.writeln();
    buf.writeln('  int toJson() => value;');
    buf.writeln('}');
  }

  void _emitPlainObject(
    StringBuffer buf,
    String name,
    Map<String, Object?> schemaMap,
  ) {
    final fields = _buildObjectFields(schemaMap);
    _emitDocComment(buf, schemaMap['description'] as String?);
    buf.writeln('final class $name {');

    // Constructor
    if (fields.isEmpty) {
      buf.writeln('  const $name({this.extra = const <String, Object?>{}});');
    } else {
      buf.writeln('  const $name({');
      for (final f in fields) {
        if (!f.isNullable && f.defaultExpr == null) {
          buf.writeln('    required this.${f.dartName},');
        } else if (f.defaultExpr != null) {
          buf.writeln('    this.${f.dartName} = ${f.defaultExpr},');
        } else {
          buf.writeln('    this.${f.dartName},');
        }
      }
      buf.writeln('    this.extra = const <String, Object?>{},');
      buf.writeln('  });');
    }
    buf.writeln();

    // fromJson + zero-copy _fromMap
    buf.writeln(
      '  factory $name.fromJson(Object? json, [String path = r\'\$\']) =>',
    );
    buf.writeln('      _fromMap(AcpJson.expectMap(json, path), path);');
    buf.writeln();
    buf.writeln('  static $name _fromMap(');
    buf.writeln('    Map<String, Object?> map,');
    buf.writeln('    String path, [');
    buf.writeln('    Set<String> extraIgnore = const <String>{},');
    buf.writeln('  ]) =>');
    buf.writeln('      $name(');
    for (final f in fields) {
      buf.writeln(
        '        ${f.dartName}: ${_emitFieldRead(f, 'map', 'path')},',
      );
    }
    buf.writeln(
      '        extra: AcpJson.extractExtra(map, _knownKeys, extraIgnore),',
    );
    buf.writeln('      );');
    buf.writeln();

    buf.writeln('  static const Set<String> _knownKeys = <String>{');
    for (final f in fields) {
      buf.writeln('    ${_dartStringLiteral(f.wireName)},');
    }
    buf.writeln('  };');
    buf.writeln();

    // Fields
    for (final f in fields) {
      _emitDocComment(buf, f.description, indent: '  ');
      buf.writeln('  final ${f.typeExpr} ${f.dartName};');
      buf.writeln();
    }
    buf.writeln(
      '  /// Unrecognized JSON properties preserved for forward compatibility.',
    );
    buf.writeln('  final Map<String, Object?> extra;');
    buf.writeln();

    // toJson
    buf.writeln('  Map<String, Object?> toJson() => <String, Object?>{');
    buf.writeln('        if (extra.isNotEmpty) ...extra,');
    for (final f in fields) {
      if (f.isNullable) {
        buf.writeln(
          '        if (${f.dartName} != null) ${_dartStringLiteral(f.wireName)}: ${f.toJsonExprBuilder('${f.dartName}!')},',
        );
      } else {
        buf.writeln(
          '        ${_dartStringLiteral(f.wireName)}: ${f.toJsonExprBuilder(f.dartName)},',
        );
      }
    }
    buf.writeln('      };');
    buf.writeln();

    // copyWith
    _emitCopyWith(buf, name, fields);
    buf.writeln();

    // Equality, hashCode, toString
    _emitEqualityAndToString(buf, name, fields);

    buf.writeln('}');
  }

  void _emitTaggedUnion(
    StringBuffer buf,
    String name,
    Map<String, Object?> schemaMap,
  ) {
    final branches = _getUnionBranches(schemaMap)!;
    final discKey = _detectDiscriminatorKey(schemaMap, branches)!;
    final baseFields = schemaMap.containsKey('properties')
        ? _buildObjectFields(schemaMap, excludeKeys: <String>{discKey})
        : <_FieldSpec>[];

    final usedVariantClasses = <String>{...defs.keys, name, '${name}Unknown'};
    final variants = <_TaggedVariant>[];
    final untaggedFallbacks = <_TaggedVariant>[];

    for (var i = 0; i < branches.length; i++) {
      final branch = branches[i];
      if (_isCatchAllOtherBranch(branch, discKey)) continue;

      final tagValue = _extractTagConst(branch, discKey);
      final refName = _extractBranchRef(branch);
      final inlineFields = _extractBranchInlineFields(
        branch,
        excludeKeys: <String>{discKey, ...baseFields.map((f) => f.wireName)},
      );

      final String suffix;
      if (tagValue != null) {
        suffix = _toPascalCase(tagValue);
      } else if (branch['title'] is String) {
        suffix = _toPascalCase(branch['title'] as String);
      } else if (refName != null) {
        suffix = refName.startsWith(name) && refName.length > name.length
            ? refName.substring(name.length)
            : refName;
      } else {
        suffix = 'Variant${i + 1}';
      }
      final rawVariantName = '$name$suffix';
      final variantClassName = usedVariantClasses.contains(rawVariantName)
          ? _uniqueName('${rawVariantName}Variant', usedVariantClasses)
          : _uniqueName(rawVariantName, usedVariantClasses);

      final v = _TaggedVariant(
        className: variantClassName,
        tagValue: tagValue,
        refName: refName,
        inlineFields: inlineFields,
        description: branch['description'] as String?,
        isNullTagVariant:
            tagValue == null &&
            branch['title'] == 'none' &&
            refName == null &&
            inlineFields.isEmpty,
      );

      if (tagValue != null) {
        variants.add(v);
      } else {
        untaggedFallbacks.add(v);
      }
    }

    // Emit sealed base class
    _emitDocComment(buf, schemaMap['description'] as String?);
    buf.writeln('sealed class $name {');
    buf.writeln('  const $name();');
    buf.writeln();

    for (final f in baseFields) {
      _emitDocComment(buf, f.description, indent: '  ');
      buf.writeln('  ${f.typeExpr} get ${f.dartName};');
    }
    if (baseFields.isNotEmpty) buf.writeln();

    buf.writeln('  /// Discriminator wire value (`$discKey`), if present.');
    buf.writeln('  String? get discriminator;');
    buf.writeln();
    buf.writeln('  Map<String, Object?> toJson();');
    buf.writeln();

    // Base factory fromJson
    buf.writeln(
      '  factory $name.fromJson(Object? json, [String path = r\'\$\']) {',
    );
    buf.writeln('    final map = AcpJson.expectMap(json, path);');
    buf.writeln('    final rawTag = map[${_dartStringLiteral(discKey)}];');
    buf.writeln('    final tag = rawTag is String ? rawTag : null;');
    buf.writeln('    switch (tag) {');
    for (final v in variants) {
      buf.writeln('      case ${_dartStringLiteral(v.tagValue!)}:');
      buf.writeln('        return ${v.className}.fromJson(map, path);');
    }
    buf.writeln('      default:');

    if (untaggedFallbacks.isNotEmpty) {
      // Handle explicit `none` (null/omitted tag) fallback first if present.
      final noneVariants = untaggedFallbacks
          .where((v) => v.isNullTagVariant)
          .toList();
      final otherFallbacks = untaggedFallbacks
          .where((v) => !v.isNullTagVariant)
          .toList();
      if (noneVariants.isNotEmpty) {
        buf.writeln('        if (tag == null) {');
        buf.writeln(
          '          return ${noneVariants.first.className}.fromJson(map, path);',
        );
        buf.writeln('        }');
      }
      if (otherFallbacks.isNotEmpty) {
        buf.writeln('        if (tag == null) {');
        for (final fb in otherFallbacks) {
          buf.writeln('          try {');
          buf.writeln(
            '            return ${fb.className}.fromJson(map, path);',
          );
          buf.writeln('          } on AcpFormatException {');
          buf.writeln('            // Try next fallback variant.');
          buf.writeln('          }');
        }
        buf.writeln('        }');
      }
    }

    buf.writeln('        return ${name}Unknown.fromJson(map, path);');
    buf.writeln('    }');
    buf.writeln('  }');
    buf.writeln('}');
    buf.writeln();

    // Emit each known variant (tagged + untagged fallback)
    for (final v in <_TaggedVariant>[...variants, ...untaggedFallbacks]) {
      _emitTaggedVariantClass(buf, name, discKey, baseFields, v);
      buf.writeln();
    }

    // Emit forward-compatible Unknown variant
    buf.writeln(
      '/// Forward-compatible fallback for unrecognized [$name] variants.',
    );
    buf.writeln('final class ${name}Unknown extends $name {');
    buf.writeln('  const ${name}Unknown({');
    for (final f in baseFields) {
      if (!f.isNullable && f.defaultExpr == null) {
        buf.writeln('    required this.${f.dartName},');
      } else if (f.defaultExpr != null) {
        buf.writeln('    this.${f.dartName} = ${f.defaultExpr},');
      } else {
        buf.writeln('    this.${f.dartName},');
      }
    }
    buf.writeln('    this.discriminator,');
    buf.writeln('    required this.rawJson,');
    buf.writeln('  });');
    buf.writeln();
    buf.writeln(
      "  factory ${name}Unknown.fromJson(Object? json, [String path = r'\$']) {",
    );
    buf.writeln('    final map = AcpJson.expectMap(json, path);');
    buf.writeln('    final rawTag = map[${_dartStringLiteral(discKey)}];');
    buf.writeln('    return ${name}Unknown(');
    for (final f in baseFields) {
      buf.writeln('      ${f.dartName}: ${_emitFieldRead(f, 'map', 'path')},');
    }
    buf.writeln('      discriminator: rawTag is String ? rawTag : null,');
    buf.writeln('      rawJson: Map<String, Object?>.unmodifiable(map),');
    buf.writeln('    );');
    buf.writeln('  }');
    buf.writeln();
    for (final f in baseFields) {
      buf.writeln('  @override');
      buf.writeln('  final ${f.typeExpr} ${f.dartName};');
    }
    buf.writeln('  @override');
    buf.writeln('  final String? discriminator;');
    buf.writeln('  final Map<String, Object?> rawJson;');
    buf.writeln();
    buf.writeln('  @override');
    buf.writeln(
      '  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);',
    );
    buf.writeln();
    buf.writeln('  @override');
    buf.writeln('  bool operator ==(Object other) =>');
    buf.writeln('      identical(this, other) ||');
    buf.writeln('      (other is ${name}Unknown &&');
    buf.writeln('          other.discriminator == discriminator &&');
    buf.writeln('          AcpJson.deepEquals(other.rawJson, rawJson));');
    buf.writeln();
    buf.writeln('  @override');
    buf.writeln(
      '  int get hashCode => Object.hash(discriminator, AcpJson.deepHash(rawJson));',
    );
    buf.writeln();
    buf.writeln('  @override');
    buf.writeln(
      "  String toString() => '${name}Unknown(discriminator: \$discriminator, rawJson: \$rawJson)';",
    );
    buf.writeln('}');
  }

  void _emitTaggedVariantClass(
    StringBuffer buf,
    String parentName,
    String discKey,
    List<_FieldSpec> baseFields,
    _TaggedVariant v,
  ) {
    _emitDocComment(buf, v.description);
    buf.writeln('final class ${v.className} extends $parentName {');

    final hasValue = v.refName != null;
    final allFields = <_FieldSpec>[...baseFields, ...v.inlineFields];

    // Constructor
    if (allFields.isEmpty && !hasValue) {
      buf.writeln(
        '  const ${v.className}({this.extra = const <String, Object?>{}});',
      );
    } else if (allFields.isEmpty && hasValue) {
      buf.writeln(
        '  const ${v.className}(this.value, {this.extra = const <String, Object?>{}});',
      );
    } else {
      buf.writeln('  const ${v.className}({');
      for (final f in baseFields) {
        if (!f.isNullable && f.defaultExpr == null) {
          buf.writeln('    required this.${f.dartName},');
        } else if (f.defaultExpr != null) {
          buf.writeln('    this.${f.dartName} = ${f.defaultExpr},');
        } else {
          buf.writeln('    this.${f.dartName},');
        }
      }
      if (hasValue) {
        buf.writeln('    required this.value,');
      }
      for (final f in v.inlineFields) {
        if (!f.isNullable && f.defaultExpr == null) {
          buf.writeln('    required this.${f.dartName},');
        } else if (f.defaultExpr != null) {
          buf.writeln('    this.${f.dartName} = ${f.defaultExpr},');
        } else {
          buf.writeln('    this.${f.dartName},');
        }
      }
      buf.writeln('    this.extra = const <String, Object?>{},');
      buf.writeln('  });');
    }
    buf.writeln();

    // fromJson
    final omitForRef = hasValue
        ? _keysToOmitForDelegatedRef(v.refName!, <String>{
            if (v.tagValue != null) discKey,
            ...baseFields.map((f) => f.wireName),
            ...v.inlineFields.map((f) => f.wireName),
          })
        : const <String>{};

    buf.writeln(
      '  factory ${v.className}.fromJson(Object? json, [String path = r\'\$\']) {',
    );
    buf.writeln('    final map = AcpJson.expectMap(json, path);');
    final useZeroCopyFromMap =
        hasValue && defKinds[v.refName!] == _DefKind.plainObject;
    if (hasValue && !useZeroCopyFromMap && omitForRef.isNotEmpty) {
      buf.writeln(
        '    final payloadMap = AcpJson.omitKeys(map, _delegatedOmitKeys);',
      );
    }
    final payloadVar =
        (hasValue && !useZeroCopyFromMap && omitForRef.isNotEmpty)
        ? 'payloadMap'
        : 'map';
    String refParseExpr() {
      if (useZeroCopyFromMap) {
        return omitForRef.isNotEmpty
            ? '${v.refName!}._fromMap(map, path, _delegatedOmitKeys)'
            : '${v.refName!}._fromMap(map, path)';
      }
      return _parseExprForDef(v.refName!, payloadVar, 'path');
    }

    if (allFields.isEmpty && hasValue) {
      buf.writeln('    return ${v.className}(${refParseExpr()});');
    } else {
      buf.writeln('    return ${v.className}(');
      for (final f in baseFields) {
        buf.writeln(
          '      ${f.dartName}: ${_emitFieldRead(f, 'map', 'path')},',
        );
      }
      if (hasValue) {
        buf.writeln('      value: ${refParseExpr()},');
      }
      for (final f in v.inlineFields) {
        buf.writeln(
          '      ${f.dartName}: ${_emitFieldRead(f, 'map', 'path')},',
        );
      }
      if (!hasValue) {
        buf.writeln('      extra: AcpJson.extractExtra(map, _knownKeys),');
      }
      buf.writeln('    );');
    }
    buf.writeln('  }');
    buf.writeln();

    if (hasValue && omitForRef.isNotEmpty) {
      buf.writeln('  static const Set<String> _delegatedOmitKeys = <String>{');
      for (final k in omitForRef) {
        buf.writeln('    ${_dartStringLiteral(k)},');
      }
      buf.writeln('  };');
      buf.writeln();
    }

    if (!hasValue) {
      buf.writeln('  static const Set<String> _knownKeys = <String>{');
      buf.writeln('    ${_dartStringLiteral(discKey)},');
      for (final f in allFields) {
        buf.writeln('    ${_dartStringLiteral(f.wireName)},');
      }
      buf.writeln('  };');
      buf.writeln();
    }

    for (final f in baseFields) {
      buf.writeln('  @override');
      buf.writeln('  final ${f.typeExpr} ${f.dartName};');
    }
    if (hasValue) {
      buf.writeln('  final ${v.refName} value;');
    }
    for (final f in v.inlineFields) {
      _emitDocComment(buf, f.description, indent: '  ');
      buf.writeln('  final ${f.typeExpr} ${f.dartName};');
    }
    buf.writeln('  final Map<String, Object?> extra;');
    buf.writeln();

    buf.writeln('  @override');
    if (v.tagValue != null) {
      buf.writeln(
        '  String get discriminator => ${_dartStringLiteral(v.tagValue!)};',
      );
    } else {
      buf.writeln('  String? get discriminator => null;');
    }
    buf.writeln();

    // toJson
    buf.writeln('  @override');
    buf.writeln('  Map<String, Object?> toJson() => <String, Object?>{');
    buf.writeln('        if (extra.isNotEmpty) ...extra,');
    if (hasValue) {
      buf.writeln('        ...${_toJsonExprForDef(v.refName!, 'value')},');
    }
    for (final f in allFields) {
      if (f.isNullable) {
        buf.writeln(
          '        if (${f.dartName} != null) ${_dartStringLiteral(f.wireName)}: ${f.toJsonExprBuilder('${f.dartName}!')},',
        );
      } else {
        buf.writeln(
          '        ${_dartStringLiteral(f.wireName)}: ${f.toJsonExprBuilder(f.dartName)},',
        );
      }
    }
    if (v.tagValue != null) {
      buf.writeln(
        '        ${_dartStringLiteral(discKey)}: ${_dartStringLiteral(v.tagValue!)},',
      );
    }
    buf.writeln('      };');
    buf.writeln();

    // == / hashCode / toString
    final eqFields = <String>[
      ...baseFields.map((f) => f.dartName),
      if (hasValue) 'value',
      ...v.inlineFields.map((f) => f.dartName),
      'extra',
    ];
    buf.writeln('  @override');
    buf.writeln('  bool operator ==(Object other) =>');
    buf.writeln('      identical(this, other) ||');
    buf.writeln('      (other is ${v.className}');
    for (final fn in eqFields) {
      buf.writeln('          && AcpJson.deepEquals(other.$fn, $fn)');
    }
    buf.writeln('      );');
    buf.writeln();
    buf.writeln('  @override');
    if (eqFields.length == 1) {
      buf.writeln('  int get hashCode => AcpJson.deepHash(${eqFields.first});');
    } else if (eqFields.length <= 20) {
      buf.writeln('  int get hashCode => Object.hash(');
      for (final fn in eqFields) {
        buf.writeln('        AcpJson.deepHash($fn),');
      }
      buf.writeln('      );');
    } else {
      buf.writeln('  int get hashCode => Object.hashAll(<Object?>[');
      for (final fn in eqFields) {
        buf.writeln('        AcpJson.deepHash($fn),');
      }
      buf.writeln('      ]);');
    }
    buf.writeln();
    final strParts = eqFields.map((fn) => '$fn: \$$fn').join(', ');
    buf.writeln('  @override');
    buf.writeln("  String toString() => '${v.className}($strParts)';");
    buf.writeln('}');
  }

  void _emitUntaggedUnion(
    StringBuffer buf,
    String name,
    Map<String, Object?> schemaMap,
  ) {
    final branches = _getUnionBranches(schemaMap)!;
    final baseFields = schemaMap.containsKey('properties')
        ? _buildObjectFields(schemaMap)
        : <_FieldSpec>[];

    final usedNames = <String>{...defs.keys, name, '${name}Unknown'};
    final variants = <_UntaggedVariant>[];

    String pickVariantName(String raw) => usedNames.contains(raw)
        ? _uniqueName('${raw}Variant', usedNames)
        : _uniqueName(raw, usedNames);

    for (var i = 0; i < branches.length; i++) {
      final branch = branches[i];
      final refName = _extractBranchRef(branch);
      final title = branch['title'] as String?;

      if (refName != null) {
        final suffix = title != null
            ? _toPascalCase(title)
            : (refName.startsWith(name) && refName.length > name.length
                  ? refName.substring(name.length)
                  : refName);
        final vName = pickVariantName('$name$suffix');
        final requiredKeys = _requiredKeysForRef(refName);
        variants.add(
          _UntaggedVariant(
            className: vName,
            kind: _UntaggedKind.refObject,
            refName: refName,
            requiredKeys: requiredKeys,
            description: branch['description'] as String?,
          ),
        );
        continue;
      }

      final type = branch['type'];
      if (type == 'null') {
        final vName = pickVariantName('${name}Null');
        variants.add(
          _UntaggedVariant(
            className: vName,
            kind: _UntaggedKind.nullValue,
            description: branch['description'] as String?,
          ),
        );
        continue;
      }
      if (type == 'string') {
        final vName = pickVariantName('${name}String');
        variants.add(
          _UntaggedVariant(
            className: vName,
            kind: _UntaggedKind.stringValue,
            description: branch['description'] as String?,
          ),
        );
        continue;
      }
      if (type == 'integer') {
        final vName = pickVariantName('${name}Int');
        variants.add(
          _UntaggedVariant(
            className: vName,
            kind: _UntaggedKind.intValue,
            description: branch['description'] as String?,
          ),
        );
        continue;
      }
      if (type == 'number') {
        final vName = pickVariantName('${name}Number');
        variants.add(
          _UntaggedVariant(
            className: vName,
            kind: _UntaggedKind.doubleValue,
            description: branch['description'] as String?,
          ),
        );
        continue;
      }
      if (type == 'boolean') {
        final vName = pickVariantName('${name}Bool');
        variants.add(
          _UntaggedVariant(
            className: vName,
            kind: _UntaggedKind.boolValue,
            description: branch['description'] as String?,
          ),
        );
        continue;
      }
      if (type == 'array') {
        final itemsSchema = branch['items'];
        final itemType = _resolveType(
          itemsSchema is Map<String, Object?>
              ? itemsSchema
              : <String, Object?>{},
        );
        final suffix = title != null
            ? _toPascalCase(title)
            : '${_toPascalCase(itemType.nonNullDartType)}List';
        final vName = pickVariantName('$name$suffix');
        variants.add(
          _UntaggedVariant(
            className: vName,
            kind: _UntaggedKind.listValue,
            listItemType: itemType,
            description: branch['description'] as String?,
          ),
        );
        continue;
      }
      if (type == 'object' || branch.containsKey('properties')) {
        final inlineFields = _extractBranchInlineFields(
          branch,
          excludeKeys: baseFields.map((f) => f.wireName).toSet(),
        );
        final suffix = title != null ? _toPascalCase(title) : 'Variant${i + 1}';
        final vName = pickVariantName('$name$suffix');
        variants.add(
          _UntaggedVariant(
            className: vName,
            kind: _UntaggedKind.inlineObject,
            inlineFields: inlineFields,
            requiredKeys: _stringSet(branch['required']),
            description: branch['description'] as String?,
          ),
        );
        continue;
      }

      // Catch-all untyped branch (e.g. ElicitationContentValue Other)
      final suffix = title != null ? _toPascalCase(title) : 'Other';
      final vName = pickVariantName('$name$suffix');
      variants.add(
        _UntaggedVariant(
          className: vName,
          kind: _UntaggedKind.anyValue,
          description: branch['description'] as String?,
        ),
      );
    }

    // Sort object variants by descending requiredKeys count for most-specific-first matching.
    final orderedTryVariants = List<_UntaggedVariant>.of(variants)
      ..sort((a, b) {
        int rank(_UntaggedVariant v) => switch (v.kind) {
          _UntaggedKind.nullValue => 0,
          _UntaggedKind.boolValue => 1,
          _UntaggedKind.intValue => 2,
          _UntaggedKind.doubleValue => 3,
          _UntaggedKind.stringValue => 4,
          _UntaggedKind.listValue => 5,
          _UntaggedKind.refObject => 6,
          _UntaggedKind.inlineObject => 7,
          _UntaggedKind.anyValue => 99,
        };
        final r = rank(a).compareTo(rank(b));
        if (r != 0) return r;
        return b.requiredKeys.length.compareTo(a.requiredKeys.length);
      });

    // Determine whether this union is always an object (e.g. has baseFields or all object variants).
    final allAreObjects =
        baseFields.isNotEmpty ||
        variants.every(
          (v) =>
              v.kind == _UntaggedKind.refObject ||
              v.kind == _UntaggedKind.inlineObject,
        );

    _emitDocComment(buf, schemaMap['description'] as String?);
    buf.writeln('sealed class $name {');
    buf.writeln('  const $name();');
    buf.writeln();
    for (final f in baseFields) {
      _emitDocComment(buf, f.description, indent: '  ');
      buf.writeln('  ${f.typeExpr} get ${f.dartName};');
    }
    if (baseFields.isNotEmpty) buf.writeln();
    buf.writeln(
      '  ${allAreObjects ? 'Map<String, Object?>' : 'Object?'} toJson();',
    );
    buf.writeln();

    // Base fromJson
    buf.writeln(
      '  factory $name.fromJson(Object? json, [String path = r\'\$\']) {',
    );
    if (allAreObjects) {
      buf.writeln('    final map = AcpJson.expectMap(json, path);');
    }
    for (final v in orderedTryVariants) {
      switch (v.kind) {
        case _UntaggedKind.nullValue:
          buf.writeln('    if (json == null) {');
          buf.writeln('      return const ${v.className}();');
          buf.writeln('    }');
        case _UntaggedKind.boolValue:
          buf.writeln('    if (json is bool) {');
          buf.writeln('      return ${v.className}(json);');
          buf.writeln('    }');
        case _UntaggedKind.intValue:
          buf.writeln('    if (json is int) {');
          buf.writeln('      return ${v.className}(json);');
          buf.writeln('    }');
          buf.writeln(
            '    if (json is double && json.isFinite && json == json.truncateToDouble()) {',
          );
          buf.writeln('      return ${v.className}(json.toInt());');
          buf.writeln('    }');
        case _UntaggedKind.doubleValue:
          buf.writeln('    if (json is num && json.isFinite) {');
          buf.writeln('      return ${v.className}(json.toDouble());');
          buf.writeln('    }');
        case _UntaggedKind.stringValue:
          buf.writeln('    if (json is String) {');
          buf.writeln('      return ${v.className}(json);');
          buf.writeln('    }');
        case _UntaggedKind.listValue:
          buf.writeln('    if (json is List) {');
          buf.writeln('      try {');
          buf.writeln('        return ${v.className}.fromJson(json, path);');
          buf.writeln('      } on AcpFormatException {');
          buf.writeln('        // Try next list variant.');
          buf.writeln('      }');
          buf.writeln('    }');
        case _UntaggedKind.refObject:
        case _UntaggedKind.inlineObject:
          final mapVar = allAreObjects ? 'map' : 'json';
          if (!allAreObjects) {
            buf.writeln('    if (json is Map) {');
          }
          final indent = allAreObjects ? '    ' : '      ';
          if (v.requiredKeys.isNotEmpty) {
            final cond = v.requiredKeys
                .map(
                  (k) =>
                      '${allAreObjects ? 'map' : 'json'}.containsKey(${_dartStringLiteral(k)})',
                )
                .join(' && ');
            buf.writeln('${indent}if ($cond) {');
            buf.writeln('$indent  try {');
            buf.writeln(
              '$indent    return ${v.className}.fromJson($mapVar, path);',
            );
            buf.writeln('$indent  } on AcpFormatException {');
            buf.writeln('$indent    // Try next variant.');
            buf.writeln('$indent  }');
            buf.writeln('$indent}');
          } else {
            buf.writeln('${indent}try {');
            buf.writeln(
              '$indent  return ${v.className}.fromJson($mapVar, path);',
            );
            buf.writeln('$indent} on AcpFormatException {');
            buf.writeln('$indent  // Try next variant.');
            buf.writeln('$indent}');
          }
          if (!allAreObjects) {
            buf.writeln('    }');
          }
        case _UntaggedKind.anyValue:
          buf.writeln('    return ${v.className}(json);');
      }
    }

    final hasAnyCatchAll = orderedTryVariants.any(
      (v) => v.kind == _UntaggedKind.anyValue,
    );
    if (!hasAnyCatchAll) {
      if (allAreObjects) {
        buf.writeln('    return ${name}Unknown.fromJson(map, path);');
      } else {
        buf.writeln('    return ${name}Unknown(json);');
      }
    }
    buf.writeln('  }');
    buf.writeln('}');
    buf.writeln();

    // Emit each variant class
    for (final v in variants) {
      _emitUntaggedVariantClass(
        buf,
        name,
        baseFields,
        v,
        allAreObjects: allAreObjects,
      );
      buf.writeln();
    }

    // Always emit Unknown variant if no explicit catch-all `anyValue` variant exists
    if (!hasAnyCatchAll) {
      buf.writeln(
        '/// Forward-compatible fallback for unrecognized [$name] values.',
      );
      buf.writeln('final class ${name}Unknown extends $name {');
      if (allAreObjects) {
        buf.writeln('  const ${name}Unknown({');
        for (final f in baseFields) {
          if (!f.isNullable && f.defaultExpr == null) {
            buf.writeln('    required this.${f.dartName},');
          } else if (f.defaultExpr != null) {
            buf.writeln('    this.${f.dartName} = ${f.defaultExpr},');
          } else {
            buf.writeln('    this.${f.dartName},');
          }
        }
        buf.writeln('    required this.rawJson,');
        buf.writeln('  });');
        buf.writeln();
        buf.writeln(
          "  factory ${name}Unknown.fromJson(Object? json, [String path = r'\$']) {",
        );
        buf.writeln('    final map = AcpJson.expectMap(json, path);');
        buf.writeln('    return ${name}Unknown(');
        for (final f in baseFields) {
          buf.writeln(
            '      ${f.dartName}: ${_emitFieldRead(f, 'map', 'path')},',
          );
        }
        buf.writeln('      rawJson: Map<String, Object?>.unmodifiable(map),');
        buf.writeln('    );');
        buf.writeln('  }');
        buf.writeln();
        for (final f in baseFields) {
          buf.writeln('  @override');
          buf.writeln('  final ${f.typeExpr} ${f.dartName};');
        }
        buf.writeln('  final Map<String, Object?> rawJson;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln(
          '  Map<String, Object?> toJson() => Map<String, Object?>.of(rawJson);',
        );
      } else {
        buf.writeln('  const ${name}Unknown(this.rawJson);');
        buf.writeln();
        buf.writeln('  final Object? rawJson;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  Object? toJson() => rawJson;');
      }
      buf.writeln();
      buf.writeln('  @override');
      buf.writeln('  bool operator ==(Object other) =>');
      buf.writeln('      identical(this, other) ||');
      buf.writeln(
        '      (other is ${name}Unknown && AcpJson.deepEquals(other.rawJson, rawJson));',
      );
      buf.writeln();
      buf.writeln('  @override');
      buf.writeln('  int get hashCode => AcpJson.deepHash(rawJson);');
      buf.writeln();
      buf.writeln('  @override');
      buf.writeln("  String toString() => '${name}Unknown(\$rawJson)';");
      buf.writeln('}');
    }
  }

  void _emitUntaggedVariantClass(
    StringBuffer buf,
    String parentName,
    List<_FieldSpec> baseFields,
    _UntaggedVariant v, {
    required bool allAreObjects,
  }) {
    _emitDocComment(buf, v.description);
    buf.writeln('final class ${v.className} extends $parentName {');

    switch (v.kind) {
      case _UntaggedKind.nullValue:
        buf.writeln('  const ${v.className}();');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  Object? toJson() => null;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln(
          '  bool operator ==(Object other) => other is ${v.className};',
        );
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  int get hashCode => runtimeType.hashCode;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln("  String toString() => '${v.className}()';");

      case _UntaggedKind.stringValue:
      case _UntaggedKind.intValue:
      case _UntaggedKind.doubleValue:
      case _UntaggedKind.boolValue:
      case _UntaggedKind.anyValue:
        final dartType = switch (v.kind) {
          _UntaggedKind.stringValue => 'String',
          _UntaggedKind.intValue => 'int',
          _UntaggedKind.doubleValue => 'double',
          _UntaggedKind.boolValue => 'bool',
          _ => 'Object?',
        };
        buf.writeln('  const ${v.className}(this.value);');
        buf.writeln();
        buf.writeln('  final $dartType value;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  Object? toJson() => value;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  bool operator ==(Object other) =>');
        buf.writeln('      identical(this, other) ||');
        buf.writeln(
          '      (other is ${v.className} && AcpJson.deepEquals(other.value, value));',
        );
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  int get hashCode => AcpJson.deepHash(value);');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln("  String toString() => '${v.className}(\$value)';");

      case _UntaggedKind.listValue:
        final item = v.listItemType!;
        buf.writeln('  const ${v.className}(this.value);');
        buf.writeln();
        buf.writeln(
          "  factory ${v.className}.fromJson(Object? json, [String path = r'\$']) =>",
        );
        buf.writeln(
          '      ${v.className}(AcpJson.expectList<${item.dartType}>(json, (item, p) => ${item.parseExpr('item', 'p')}, path: path));',
        );
        buf.writeln();
        buf.writeln('  final List<${item.dartType}> value;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln(
          '  List<Object?> toJson() => value.map<Object?>((item) => ${item.toJsonExpr('item')}).toList();',
        );
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  bool operator ==(Object other) =>');
        buf.writeln('      identical(this, other) ||');
        buf.writeln(
          '      (other is ${v.className} && AcpJson.deepEquals(other.value, value));',
        );
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  int get hashCode => AcpJson.deepHash(value);');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln("  String toString() => '${v.className}(\$value)';");

      case _UntaggedKind.refObject:
        final ref = v.refName!;
        final omitForRef = _keysToOmitForDelegatedRef(
          ref,
          baseFields.map((f) => f.wireName).toSet(),
        );
        if (baseFields.isEmpty) {
          buf.writeln('  const ${v.className}(this.value);');
        } else {
          buf.writeln('  const ${v.className}({');
          for (final f in baseFields) {
            if (!f.isNullable && f.defaultExpr == null) {
              buf.writeln('    required this.${f.dartName},');
            } else if (f.defaultExpr != null) {
              buf.writeln('    this.${f.dartName} = ${f.defaultExpr},');
            } else {
              buf.writeln('    this.${f.dartName},');
            }
          }
          buf.writeln('    required this.value,');
          buf.writeln('  });');
        }
        buf.writeln();
        buf.writeln(
          '  factory ${v.className}.fromJson(Object? json, [String path = r\'\$\']) {',
        );
        buf.writeln('    final map = AcpJson.expectMap(json, path);');
        final useZeroCopyFromMap = defKinds[ref] == _DefKind.plainObject;
        if (!useZeroCopyFromMap && omitForRef.isNotEmpty) {
          buf.writeln(
            '    final payloadMap = AcpJson.omitKeys(map, _delegatedOmitKeys);',
          );
        }
        final payloadVar = (!useZeroCopyFromMap && omitForRef.isNotEmpty)
            ? 'payloadMap'
            : 'map';
        final refParse = useZeroCopyFromMap
            ? (omitForRef.isNotEmpty
                  ? '$ref._fromMap(map, path, _delegatedOmitKeys)'
                  : '$ref._fromMap(map, path)')
            : _parseExprForDef(ref, payloadVar, 'path');
        if (baseFields.isEmpty) {
          buf.writeln('    return ${v.className}($refParse);');
        } else {
          buf.writeln('    return ${v.className}(');
          for (final f in baseFields) {
            buf.writeln(
              '      ${f.dartName}: ${_emitFieldRead(f, 'map', 'path')},',
            );
          }
          buf.writeln('      value: $refParse,');
          buf.writeln('    );');
        }
        buf.writeln('  }');
        buf.writeln();
        if (omitForRef.isNotEmpty) {
          buf.writeln(
            '  static const Set<String> _delegatedOmitKeys = <String>{',
          );
          for (final k in omitForRef) {
            buf.writeln('    ${_dartStringLiteral(k)},');
          }
          buf.writeln('  };');
          buf.writeln();
        }
        for (final f in baseFields) {
          buf.writeln('  @override');
          buf.writeln('  final ${f.typeExpr} ${f.dartName};');
        }
        buf.writeln('  final $ref value;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln(
          '  ${allAreObjects ? 'Map<String, Object?>' : 'Object?'} toJson() => <String, Object?>{',
        );
        buf.writeln('        ...${_toJsonExprForDef(ref, 'value')},');
        for (final f in baseFields) {
          if (f.isNullable) {
            buf.writeln(
              '        if (${f.dartName} != null) ${_dartStringLiteral(f.wireName)}: ${f.toJsonExprBuilder('${f.dartName}!')},',
            );
          } else {
            buf.writeln(
              '        ${_dartStringLiteral(f.wireName)}: ${f.toJsonExprBuilder(f.dartName)},',
            );
          }
        }
        buf.writeln('      };');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  bool operator ==(Object other) =>');
        buf.writeln('      identical(this, other) ||');
        buf.writeln('      (other is ${v.className}');
        for (final f in baseFields) {
          buf.writeln(
            '          && AcpJson.deepEquals(other.${f.dartName}, ${f.dartName})',
          );
        }
        buf.writeln('          && AcpJson.deepEquals(other.value, value));');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln('  int get hashCode => Object.hashAll(<Object?>[');
        for (final f in baseFields) {
          buf.writeln('        AcpJson.deepHash(${f.dartName}),');
        }
        buf.writeln('        AcpJson.deepHash(value),');
        buf.writeln('      ]);');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln("  String toString() => '${v.className}(value: \$value)';");

      case _UntaggedKind.inlineObject:
        final allFields = <_FieldSpec>[...baseFields, ...v.inlineFields];
        buf.writeln('  const ${v.className}({');
        for (final f in allFields) {
          if (!f.isNullable && f.defaultExpr == null) {
            buf.writeln('    required this.${f.dartName},');
          } else if (f.defaultExpr != null) {
            buf.writeln('    this.${f.dartName} = ${f.defaultExpr},');
          } else {
            buf.writeln('    this.${f.dartName},');
          }
        }
        buf.writeln('    this.extra = const <String, Object?>{},');
        buf.writeln('  });');
        buf.writeln();
        buf.writeln(
          "  factory ${v.className}.fromJson(Object? json, [String path = r'\$']) {",
        );
        buf.writeln('    final map = AcpJson.expectMap(json, path);');
        buf.writeln('    return ${v.className}(');
        for (final f in allFields) {
          buf.writeln(
            '      ${f.dartName}: ${_emitFieldRead(f, 'map', 'path')},',
          );
        }
        buf.writeln('      extra: AcpJson.extractExtra(map, _knownKeys),');
        buf.writeln('    );');
        buf.writeln('  }');
        buf.writeln();
        buf.writeln('  static const Set<String> _knownKeys = <String>{');
        for (final f in allFields) {
          buf.writeln('    ${_dartStringLiteral(f.wireName)},');
        }
        buf.writeln('  };');
        buf.writeln();
        for (final f in baseFields) {
          buf.writeln('  @override');
          buf.writeln('  final ${f.typeExpr} ${f.dartName};');
        }
        for (final f in v.inlineFields) {
          _emitDocComment(buf, f.description, indent: '  ');
          buf.writeln('  final ${f.typeExpr} ${f.dartName};');
        }
        buf.writeln('  final Map<String, Object?> extra;');
        buf.writeln();
        buf.writeln('  @override');
        buf.writeln(
          '  ${allAreObjects ? 'Map<String, Object?>' : 'Object?'} toJson() => <String, Object?>{',
        );
        buf.writeln('        if (extra.isNotEmpty) ...extra,');
        for (final f in allFields) {
          if (f.isNullable) {
            buf.writeln(
              '        if (${f.dartName} != null) ${_dartStringLiteral(f.wireName)}: ${f.toJsonExprBuilder('${f.dartName}!')},',
            );
          } else {
            buf.writeln(
              '        ${_dartStringLiteral(f.wireName)}: ${f.toJsonExprBuilder(f.dartName)},',
            );
          }
        }
        buf.writeln('      };');
        buf.writeln();
        _emitEqualityAndToString(buf, v.className, allFields);
    }

    buf.writeln('}');
  }

  void _emitCopyWith(StringBuffer buf, String name, List<_FieldSpec> fields) {
    buf.writeln('  $name copyWith({');
    for (final f in fields) {
      if (f.isNullable) {
        buf.writeln('    Object? ${f.dartName} = acpUnset,');
      } else {
        buf.writeln('    ${f.typeExpr}? ${f.dartName},');
      }
    }
    buf.writeln('    Map<String, Object?>? extra,');
    buf.writeln('  }) =>');
    buf.writeln('      $name(');
    for (final f in fields) {
      if (f.isNullable) {
        buf.writeln(
          '        ${f.dartName}: identical(${f.dartName}, acpUnset) ? this.${f.dartName} : ${f.dartName} as ${f.typeExpr},',
        );
      } else {
        buf.writeln(
          '        ${f.dartName}: ${f.dartName} ?? this.${f.dartName},',
        );
      }
    }
    buf.writeln('        extra: extra ?? this.extra,');
    buf.writeln('      );');
  }

  void _emitEqualityAndToString(
    StringBuffer buf,
    String name,
    List<_FieldSpec> fields,
  ) {
    buf.writeln('  @override');
    buf.writeln('  bool operator ==(Object other) =>');
    buf.writeln('      identical(this, other) ||');
    buf.writeln('      (other is $name');
    for (final f in fields) {
      buf.writeln(
        '          && AcpJson.deepEquals(other.${f.dartName}, ${f.dartName})',
      );
    }
    buf.writeln('          && AcpJson.deepEquals(other.extra, extra));');
    buf.writeln();

    buf.writeln('  @override');
    if (fields.isEmpty) {
      buf.writeln('  int get hashCode => AcpJson.deepHash(extra);');
    } else if (fields.length + 1 <= 20) {
      buf.writeln('  int get hashCode => Object.hash(');
      for (final f in fields) {
        buf.writeln('        AcpJson.deepHash(${f.dartName}),');
      }
      buf.writeln('        AcpJson.deepHash(extra),');
      buf.writeln('      );');
    } else {
      buf.writeln('  int get hashCode => Object.hashAll(<Object?>[');
      for (final f in fields) {
        buf.writeln('        AcpJson.deepHash(${f.dartName}),');
      }
      buf.writeln('        AcpJson.deepHash(extra),');
      buf.writeln('      ]);');
    }
    buf.writeln();

    final summary = fields
        .map((f) => '${f.dartName}: \$${f.dartName}')
        .join(', ');
    buf.writeln('  @override');
    buf.writeln("  String toString() => '$name($summary)';");
  }

  String _emitFieldRead(_FieldSpec f, String mapVar, String pathVar) {
    final keyLit = _dartStringLiteral(f.wireName);
    final parseFn =
        f.parseTearoff ?? '(v, p) => ${f.parseExprBuilder('v', 'p')}';
    if (!f.isNullable && f.defaultExpr != null) {
      if (f.isRequired) {
        return 'AcpJson.readRequired<${f.baseTypeExpr}>('
            '$mapVar, $keyLit, $parseFn, '
            'parentPath: $pathVar, '
            'defaultOnNull: ${f.defaultOnNull}, '
            'defaultOnError: ${f.defaultOnError}, '
            'defaultValue: () => ${f.defaultExpr}'
            ')';
      }
      return 'AcpJson.readWithDefault<${f.baseTypeExpr}>('
          '$mapVar, $keyLit, $parseFn, '
          '() => ${f.defaultExpr}, '
          'parentPath: $pathVar, '
          'defaultOnNull: true, '
          'defaultOnError: ${f.defaultOnError}'
          ')';
    }
    if (!f.isNullable) {
      return 'AcpJson.readRequired<${f.baseTypeExpr}>('
          '$mapVar, $keyLit, $parseFn, '
          'parentPath: $pathVar'
          ')';
    }
    // Nullable field (or Object?)
    if (f.baseTypeExpr == 'Object?') {
      if (f.isRequired) {
        return 'AcpJson.readRequired<Object?>($mapVar, $keyLit, (v, _) => v, parentPath: $pathVar)';
      }
      return '$mapVar[$keyLit]';
    }
    return 'AcpJson.readOptional<${f.baseTypeExpr}>('
        '$mapVar, $keyLit, $parseFn, '
        'parentPath: $pathVar, '
        'defaultOnError: ${f.defaultOnError}'
        ')';
  }

  List<_FieldSpec> _buildObjectFields(
    Map<String, Object?> schemaMap, {
    Set<String> excludeKeys = const <String>{},
  }) {
    final props =
        (schemaMap['properties'] as Map<String, Object?>?) ??
        <String, Object?>{};
    final requiredSet = _stringSet(schemaMap['required']);
    final usedNames = <String>{'extra'};
    final fields = <_FieldSpec>[];

    for (final entry in props.entries) {
      final wireName = entry.key;
      if (excludeKeys.contains(wireName)) continue;
      final propRaw = entry.value;
      final propSchema = propRaw is Map<String, Object?>
          ? propRaw
          : <String, Object?>{};

      final isRequired = requiredSet.contains(wireName);
      final defaultOnNull = propSchema['x-deserialize-default-on-null'] == true;
      final defaultOnError =
          propSchema['x-deserialize-default-on-error'] == true;
      final skipInvalidItems =
          propSchema['x-deserialize-skip-invalid-items'] == true;

      final typeInfo = _resolveType(
        propSchema,
        skipInvalidItems: skipInvalidItems,
      );

      final defaultExpr = _resolveDefaultExpr(
        propSchema,
        typeInfo,
        defaultOnNull: defaultOnNull,
      );

      // Determine Dart nullability:
      // - If typeInfo is Object?, it's already nullable.
      // - If non-nullable type has a const defaultExpr (either from schema default
      //   or x-deserialize-default-on-null), keep it non-nullable with that default!
      // - Otherwise, if not required OR explicitly nullable in schema, make nullable.
      final bool isNullable;
      if (typeInfo.dartType == 'Object?') {
        isNullable = true;
      } else if (!typeInfo.isNullable && defaultExpr != null) {
        isNullable = false;
      } else {
        isNullable = !isRequired || typeInfo.isNullable;
      }

      final baseType = typeInfo.nonNullDartType;
      final finalType = baseType == 'Object?'
          ? 'Object?'
          : (isNullable ? '$baseType?' : baseType);

      final dartName = _uniqueName(_sanitizeFieldName(wireName), usedNames);

      fields.add(
        _FieldSpec(
          wireName: wireName,
          dartName: dartName,
          typeExpr: finalType,
          baseTypeExpr: baseType == 'Object?' ? 'Object?' : baseType,
          isNullable: isNullable,
          isRequired: isRequired,
          hasDefault: defaultExpr != null,
          defaultExpr: isNullable ? null : defaultExpr,
          defaultOnNull: defaultOnNull,
          defaultOnError: defaultOnError,
          skipInvalidItems: skipInvalidItems,
          parseExprBuilder: typeInfo.parseExpr,
          parseTearoff: typeInfo.parseTearoff,
          toJsonExprBuilder: typeInfo.toJsonExpr,
          description: propSchema['description'] as String?,
          isConstTag: propSchema.containsKey('const'),
          constTagLiteral: propSchema['const'] is String
              ? _dartStringLiteral(propSchema['const'] as String)
              : null,
        ),
      );
    }
    return fields;
  }

  String? _resolveDefaultExpr(
    Map<String, Object?> propSchema,
    _TypeInfo typeInfo, {
    required bool defaultOnNull,
  }) {
    if (typeInfo.isNullable) return null;
    if (propSchema.containsKey('const') && propSchema['const'] is String) {
      return _dartStringLiteral(propSchema['const'] as String);
    }

    if (propSchema.containsKey('default')) {
      final rawDefault = propSchema['default'];
      if (rawDefault is bool && typeInfo.nonNullDartType == 'bool') {
        return rawDefault ? 'true' : 'false';
      }
      if (rawDefault is int && typeInfo.nonNullDartType == 'int') {
        return '$rawDefault';
      }
      if (rawDefault is num && typeInfo.nonNullDartType == 'double') {
        return '${rawDefault.toDouble()}';
      }
      if (rawDefault is String) {
        if (typeInfo.nonNullDartType == 'String') {
          return _dartStringLiteral(rawDefault);
        }
        if (typeInfo.refName != null &&
            defKinds[typeInfo.refName!] == _DefKind.stringEnum) {
          return 'const ${typeInfo.refName!}(${_dartStringLiteral(rawDefault)})';
        }
      }
      if (rawDefault is List && rawDefault.isEmpty && typeInfo.isList) {
        return 'const <${typeInfo.listItemType}>[]';
      }
      if (rawDefault is Map && rawDefault.isEmpty && typeInfo.isMap) {
        return 'const <String, ${typeInfo.mapValueType}>{}';
      }
      if (rawDefault is Map &&
          typeInfo.refName != null &&
          objectHasAllDefaultedFields[typeInfo.refName!] == true) {
        return 'const ${typeInfo.refName!}()';
      }
    }

    if (defaultOnNull) {
      if (typeInfo.isList) {
        return 'const <${typeInfo.listItemType}>[]';
      }
      if (typeInfo.isMap) {
        return 'const <String, ${typeInfo.mapValueType}>{}';
      }
      if (typeInfo.nonNullDartType == 'bool') {
        return 'false';
      }
    }

    return null;
  }

  _TypeInfo _resolveType(
    Map<String, Object?> s, {
    bool skipInvalidItems = false,
  }) {
    if (s.isEmpty || _isEmptyOpaqueSchema(s)) {
      return _TypeInfo(
        dartType: 'Object?',
        isNullable: true,
        parseExpr: (v, _) => v,
        toJsonExpr: (v) => v,
      );
    }

    // Direct $ref
    if (s[r'$ref'] is String) {
      final ref = _refTargetName(s[r'$ref'] as String);
      return _typeInfoForDef(ref, isNullable: false);
    }

    // allOf: [{ $ref: ... }]
    final allOfRef = _extractSingleAllOfRef(s);
    if (allOfRef != null) {
      return _typeInfoForDef(allOfRef, isNullable: false);
    }

    // anyOf / oneOf with nullable wrapper: [T, {type: null}]
    final branches = _getUnionBranches(s);
    if (branches != null) {
      final nonNull = <Map<String, Object?>>[];
      var hasNull = false;
      for (final b in branches) {
        if (b['type'] == 'null') {
          hasNull = true;
        } else {
          nonNull.add(b);
        }
      }
      if (nonNull.length == 1) {
        final inner = _resolveType(
          nonNull.first,
          skipInvalidItems: skipInvalidItems,
        );
        return _TypeInfo(
          dartType: hasNull && !inner.dartType.endsWith('?')
              ? '${inner.dartType}?'
              : inner.dartType,
          isNullable: hasNull || inner.isNullable,
          parseExpr: inner.parseExpr,
          parseTearoff: inner.parseTearoff,
          toJsonExpr: inner.toJsonExpr,
          refName: inner.refName,
          isList: inner.isList,
          listItemType: inner.listItemType,
          isMap: inner.isMap,
          mapValueType: inner.mapValueType,
          isPrimitive: inner.isPrimitive,
        );
      }
      // Multi-branch anonymous union (e.g. AgentRequest.params): preserve as Object?.
      return _TypeInfo(
        dartType: 'Object?',
        isNullable: true,
        parseExpr: (v, _) => v,
        toJsonExpr: (v) => v,
      );
    }

    // Primitive / Array / Map types
    var rawType = s['type'];
    var isNullable = false;
    if (rawType is List) {
      final nonNullTypes = rawType.where((t) => t != 'null').toList();
      isNullable = rawType.contains('null');
      rawType = nonNullTypes.length == 1 ? nonNullTypes.first : null;
    }

    switch (rawType) {
      case 'string':
        return _TypeInfo(
          dartType: isNullable ? 'String?' : 'String',
          isNullable: isNullable,
          parseExpr: (v, p) => 'AcpJson.expectString($v, $p)',
          parseTearoff: 'AcpJson.expectString',
          toJsonExpr: (v) => v,
          isPrimitive: true,
        );
      case 'boolean':
        return _TypeInfo(
          dartType: isNullable ? 'bool?' : 'bool',
          isNullable: isNullable,
          parseExpr: (v, p) => 'AcpJson.expectBool($v, $p)',
          parseTearoff: 'AcpJson.expectBool',
          toJsonExpr: (v) => v,
          isPrimitive: true,
        );
      case 'integer':
        return _TypeInfo(
          dartType: isNullable ? 'int?' : 'int',
          isNullable: isNullable,
          parseExpr: (v, p) => 'AcpJson.expectInt($v, $p)',
          parseTearoff: 'AcpJson.expectInt',
          toJsonExpr: (v) => v,
          isPrimitive: true,
        );
      case 'number':
        return _TypeInfo(
          dartType: isNullable ? 'double?' : 'double',
          isNullable: isNullable,
          parseExpr: (v, p) => 'AcpJson.expectDouble($v, $p)',
          parseTearoff: 'AcpJson.expectDouble',
          toJsonExpr: (v) => v,
          isPrimitive: true,
        );
      case 'array':
        final itemsRaw = s['items'];
        final itemInfo = _resolveType(
          itemsRaw is Map<String, Object?> ? itemsRaw : <String, Object?>{},
        );
        final itemType = itemInfo.dartType;
        if (itemType == 'String') {
          return _TypeInfo(
            dartType: isNullable ? 'List<String>?' : 'List<String>',
            isNullable: isNullable,
            isList: true,
            listItemType: 'String',
            parseExpr: (v, p) =>
                'AcpJson.expectStringList($v, $p${skipInvalidItems ? ', true' : ''})',
            parseTearoff: skipInvalidItems ? null : 'AcpJson.expectStringList',
            toJsonExpr: (v) => v,
          );
        }
        final itemParseArg =
            itemInfo.parseTearoff ??
            '(item, itemPath) => ${itemInfo.parseExpr('item', 'itemPath')}';
        return _TypeInfo(
          dartType: isNullable ? 'List<$itemType>?' : 'List<$itemType>',
          isNullable: isNullable,
          isList: true,
          listItemType: itemType,
          parseExpr: (v, p) =>
              'AcpJson.expectList<$itemType>($v, $itemParseArg, path: $p${skipInvalidItems ? ', skipInvalidItems: true' : ''})',
          toJsonExpr: (v) {
            if (itemInfo.isPrimitive || itemType == 'Object?') {
              return v;
            }
            if (itemInfo.isNullable) {
              return '$v.map<Object?>((item) => item == null ? null : ${itemInfo.toJsonExpr('item')}).toList()';
            }
            return '$v.map<Object?>((item) => ${itemInfo.toJsonExpr('item')}).toList()';
          },
        );
      case 'object':
        final addProps = s['additionalProperties'];
        if (addProps is Map<String, Object?>) {
          final valInfo = _resolveType(addProps);
          final valType = valInfo.dartType;
          final valParseArg =
              valInfo.parseTearoff ??
              '(item, itemPath) => ${valInfo.parseExpr('item', 'itemPath')}';
          return _TypeInfo(
            dartType: isNullable
                ? 'Map<String, $valType>?'
                : 'Map<String, $valType>',
            isNullable: isNullable,
            isMap: true,
            mapValueType: valType,
            parseExpr: (v, p) =>
                'AcpJson.expectMapOf<$valType>($v, $valParseArg, path: $p${skipInvalidItems ? ', skipInvalidItems: true' : ''})',
            toJsonExpr: (v) {
              if (valInfo.isPrimitive || valType == 'Object?') {
                return v;
              }
              return '$v.map<String, Object?>((k, val) => MapEntry<String, Object?>(k, ${valInfo.isNullable ? 'val == null ? null : ${valInfo.toJsonExpr('val')}' : valInfo.toJsonExpr('val')}))';
            },
          );
        }
        return _TypeInfo(
          dartType: isNullable
              ? 'Map<String, Object?>?'
              : 'Map<String, Object?>',
          isNullable: isNullable,
          isMap: true,
          mapValueType: 'Object?',
          parseExpr: (v, p) => 'AcpJson.expectMap($v, $p)',
          parseTearoff: 'AcpJson.expectMap',
          toJsonExpr: (v) => v,
        );
      default:
        return _TypeInfo(
          dartType: 'Object?',
          isNullable: true,
          parseExpr: (v, _) => v,
          toJsonExpr: (v) => v,
        );
    }
  }

  _TypeInfo _typeInfoForDef(String refName, {required bool isNullable}) {
    final kind = defKinds[refName];
    if (kind == _DefKind.typedefAlias) {
      final target = typedefTargets[refName]!;
      if (target == 'Object?') {
        return _TypeInfo(
          dartType: refName,
          isNullable: true,
          refName: refName,
          parseExpr: (v, _) => v,
          toJsonExpr: (v) => v,
        );
      }
      if (target == 'String') {
        return _TypeInfo(
          dartType: isNullable ? '$refName?' : refName,
          isNullable: isNullable,
          refName: refName,
          isPrimitive: true,
          parseExpr: (v, p) => 'AcpJson.expectString($v, $p)',
          parseTearoff: 'AcpJson.expectString',
          toJsonExpr: (v) => v,
        );
      }
      if (target == 'int') {
        return _TypeInfo(
          dartType: isNullable ? '$refName?' : refName,
          isNullable: isNullable,
          refName: refName,
          isPrimitive: true,
          parseExpr: (v, p) => 'AcpJson.expectInt($v, $p)',
          parseTearoff: 'AcpJson.expectInt',
          toJsonExpr: (v) => v,
        );
      }
      if (target == 'double') {
        return _TypeInfo(
          dartType: isNullable ? '$refName?' : refName,
          isNullable: isNullable,
          refName: refName,
          isPrimitive: true,
          parseExpr: (v, p) => 'AcpJson.expectDouble($v, $p)',
          parseTearoff: 'AcpJson.expectDouble',
          toJsonExpr: (v) => v,
        );
      }
      if (target == 'bool') {
        return _TypeInfo(
          dartType: isNullable ? '$refName?' : refName,
          isNullable: isNullable,
          refName: refName,
          isPrimitive: true,
          parseExpr: (v, p) => 'AcpJson.expectBool($v, $p)',
          parseTearoff: 'AcpJson.expectBool',
          toJsonExpr: (v) => v,
        );
      }
      if (target == 'Map<String, Object?>') {
        return _TypeInfo(
          dartType: isNullable ? '$refName?' : refName,
          isNullable: isNullable,
          refName: refName,
          isMap: true,
          mapValueType: 'Object?',
          parseExpr: (v, p) => 'AcpJson.expectMap($v, $p)',
          parseTearoff: 'AcpJson.expectMap',
          toJsonExpr: (v) => v,
        );
      }
      // Alias to another $def (e.g. InitializeProxyRequest = InitializeRequest)
      if (defKinds.containsKey(target)) {
        final inner = _typeInfoForDef(target, isNullable: isNullable);
        return _TypeInfo(
          dartType: isNullable ? '$refName?' : refName,
          isNullable: isNullable,
          refName: refName,
          parseExpr: inner.parseExpr,
          parseTearoff: inner.parseTearoff,
          toJsonExpr: inner.toJsonExpr,
        );
      }
    }

    return _TypeInfo(
      dartType: isNullable ? '$refName?' : refName,
      isNullable: isNullable,
      refName: refName,
      parseExpr: (v, p) => '$refName.fromJson($v, $p)',
      parseTearoff: '$refName.fromJson',
      toJsonExpr: (v) => '$v.toJson()',
    );
  }

  String _parseExprForDef(String defName, String valueExpr, String pathExpr) {
    final info = _typeInfoForDef(defName, isNullable: false);
    return info.parseExpr(valueExpr, pathExpr);
  }

  String _toJsonExprForDef(String defName, String valueExpr) {
    final info = _typeInfoForDef(defName, isNullable: false);
    return info.toJsonExpr(valueExpr);
  }

  // ---------------------------------------------------------------------------
  // RPC Layer Codegen (methods, typed client/agent stubs, safe handler mixins)
  // ---------------------------------------------------------------------------

  String generateRpcFile() {
    final version = (meta['version'] as int?) ?? 1;
    final sideMethods = _extractRpcMethods();

    final buf = StringBuffer();
    buf.writeln('// GENERATED CODE - DO NOT MODIFY BY HAND.');
    buf.writeln(
      '// Source: ${variant.repo} @ ${variant.tag} (${variant.channel})',
    );
    buf.writeln(
      '// ignore_for_file: lines_longer_than_80_chars, unused_import',
    );
    buf.writeln();
    buf.writeln('library;');
    buf.writeln();
    buf.writeln("import 'dart:async';");
    buf.writeln();
    buf.writeln("import '../../runtime/connection.dart';");
    buf.writeln("import '../../runtime/exceptions.dart';");
    buf.writeln("import '../../runtime/json_utils.dart';");
    buf.writeln("import 'schema.g.dart';");
    buf.writeln();

    // Protocol metadata
    buf.writeln('/// Metadata describing the generated ACP schema track.');
    buf.writeln('abstract final class AcpTrackInfo {');
    buf.writeln("  static const String trackId = '${variant.id}';");
    buf.writeln("  static const String schemaTag = '${variant.tag}';");
    buf.writeln("  static const String channel = '${variant.channel}';");
    buf.writeln('  static const int protocolVersion = $version;');
    buf.writeln('}');
    buf.writeln();

    // Method name constant classes from meta.json
    _emitMethodConstants(
      buf,
      'AcpAgentMethods',
      meta['agentMethods'] as Map<String, Object?>?,
    );
    _emitMethodConstants(
      buf,
      'AcpClientMethods',
      meta['clientMethods'] as Map<String, Object?>?,
    );
    _emitMethodConstants(
      buf,
      'AcpProtocolMethods',
      meta['protocolMethods'] as Map<String, Object?>?,
    );
    _emitMethodConstants(
      buf,
      'AcpProxyMethods',
      meta['proxyMethods'] as Map<String, Object?>?,
    );

    // Typed client calling Agent methods
    final agentMethods = sideMethods['agent'] ?? <_RpcMethodSpec>[];
    final clientMethods = sideMethods['client'] ?? <_RpcMethodSpec>[];
    final proxyMethods = sideMethods['proxy'] ?? <_RpcMethodSpec>[];

    _emitRpcCallerClass(
      buf,
      className: 'AcpAgentClient',
      doc:
          'Strongly-typed client for invoking ACP Agent requests and notifications over an [AcpConnection].',
      methods: agentMethods,
    );

    _emitRpcCallerClass(
      buf,
      className: 'AcpClientPeer',
      doc:
          'Strongly-typed peer used by an Agent to invoke ACP Client requests and notifications over an [AcpConnection].',
      methods: clientMethods,
    );

    if (proxyMethods.isNotEmpty) {
      _emitRpcCallerClass(
        buf,
        className: 'AcpProxyClient',
        doc:
            'Strongly-typed client for invoking ACP Proxy methods over an [AcpConnection].',
        methods: proxyMethods,
      );
    }

    // Safe handler base classes with default implementations so adding new
    // upstream schema methods NEVER breaks existing user subclasses!
    _emitRpcHandlerClass(
      buf,
      className: 'AcpAgentHandler',
      registerFnName: 'registerAgentHandler',
      doc:
          'Base handler for implementing an ACP Agent.\n\n'
          'Every method has a safe default implementation (returning JSON-RPC '
          '`-32601 Method not found` for requests, or no-op for notifications) '
          'so future upstream schema additions never break existing subclasses.',
      methods: agentMethods,
    );

    _emitRpcHandlerClass(
      buf,
      className: 'AcpClientHandler',
      registerFnName: 'registerClientHandler',
      doc:
          'Base handler for implementing an ACP Client.\n\n'
          'Every method has a safe default implementation (returning JSON-RPC '
          '`-32601 Method not found` for requests, or no-op for notifications) '
          'so future upstream schema additions never break existing subclasses.',
      methods: clientMethods,
    );

    if (proxyMethods.isNotEmpty) {
      _emitRpcHandlerClass(
        buf,
        className: 'AcpProxyHandler',
        registerFnName: 'registerProxyHandler',
        doc: 'Base handler for implementing an ACP Proxy.',
        methods: proxyMethods,
      );
    }

    return buf.toString();
  }

  void _emitMethodConstants(
    StringBuffer buf,
    String className,
    Map<String, Object?>? map,
  ) {
    if (map == null || map.isEmpty) return;
    buf.writeln('/// Wire method name constants for [$className].');
    buf.writeln('abstract final class $className {');
    final used = <String>{};
    for (final entry in map.entries) {
      final wire = entry.value as String;
      final dartName = _uniqueName(
        _toCamelCase(entry.key, isEnumMember: true),
        used,
      );
      buf.writeln(
        '  static const String $dartName = ${_dartStringLiteral(wire)};',
      );
    }
    buf.writeln('}');
    buf.writeln();
  }

  void _emitRpcCallerClass(
    StringBuffer buf, {
    required String className,
    required String doc,
    required List<_RpcMethodSpec> methods,
  }) {
    _emitDocComment(buf, doc);
    buf.writeln('final class $className {');
    buf.writeln('  const $className(this.connection);');
    buf.writeln();
    buf.writeln('  /// Underlying bidirectional JSON-RPC 2.0 connection.');
    buf.writeln('  final AcpConnection connection;');
    buf.writeln();

    final usedNames = <String>{'connection'};
    for (final m in methods) {
      if (m.requestType != null && m.responseType != null) {
        final methodName = _uniqueName(
          _rpcDartMethodName(m.wireMethod),
          usedNames,
        );
        final req = m.requestType!;
        final res = m.responseType!;
        final reqToJson = _toJsonExprForDef(req, 'params');
        final resFromJson = _parseExprForDef(res, 'raw', "r'\$.result'");
        buf.writeln('  /// Sends `${m.wireMethod}` request.');
        buf.writeln('  Future<$res> $methodName(');
        buf.writeln('    $req params, {');
        buf.writeln('    Duration? timeout,');
        buf.writeln('    AcpCancelToken? cancelToken,');
        buf.writeln('  }) =>');
        buf.writeln('      connection.sendRequest<$res>(');
        buf.writeln('        ${_dartStringLiteral(m.wireMethod)},');
        buf.writeln('        $reqToJson,');
        buf.writeln('        (raw) => $resFromJson,');
        buf.writeln('        timeout: timeout,');
        buf.writeln('        cancelToken: cancelToken,');
        buf.writeln('      );');
        buf.writeln();
      }
      if (m.notificationType != null) {
        final baseName = _rpcDartMethodName(m.wireMethod);
        final notifName = m.requestType != null
            ? _uniqueName('${baseName}Notification', usedNames)
            : _uniqueName(baseName, usedNames);
        final notif = m.notificationType!;
        final notifToJson = _toJsonExprForDef(notif, 'params');
        buf.writeln('  /// Sends `${m.wireMethod}` notification.');
        buf.writeln('  Future<void> $notifName($notif params) =>');
        buf.writeln('      connection.sendNotification(');
        buf.writeln('        ${_dartStringLiteral(m.wireMethod)},');
        buf.writeln('        $notifToJson,');
        buf.writeln('      );');
        buf.writeln();
      }
    }

    buf.writeln('}');
    buf.writeln();
  }

  void _emitRpcHandlerClass(
    StringBuffer buf, {
    required String className,
    required String registerFnName,
    required String doc,
    required List<_RpcMethodSpec> methods,
  }) {
    _emitDocComment(buf, doc);
    buf.writeln('abstract mixin class $className {');

    final usedNames = <String>{};
    final reqRegistrations = <(String, String, String, String)>[];
    final notifRegistrations = <(String, String, String)>[];

    for (final m in methods) {
      if (m.requestType != null && m.responseType != null) {
        final methodName = _uniqueName(
          _rpcDartMethodName(m.wireMethod),
          usedNames,
        );
        final req = m.requestType!;
        final res = m.responseType!;
        reqRegistrations.add((m.wireMethod, methodName, req, res));
        buf.writeln('  /// Handles incoming `${m.wireMethod}` request.');
        buf.writeln(
          '  FutureOr<$res> $methodName($req params, AcpRequestContext context) =>',
        );
        buf.writeln(
          '      throw AcpRpcException.methodNotFound(${_dartStringLiteral(m.wireMethod)});',
        );
        buf.writeln();
      }
      if (m.notificationType != null) {
        final baseName = _rpcDartMethodName(m.wireMethod);
        final notifName = m.requestType != null
            ? _uniqueName('${baseName}Notification', usedNames)
            : _uniqueName(baseName, usedNames);
        final notif = m.notificationType!;
        notifRegistrations.add((m.wireMethod, notifName, notif));
        buf.writeln('  /// Handles incoming `${m.wireMethod}` notification.');
        buf.writeln('  FutureOr<void> $notifName($notif params) {}');
        buf.writeln();
      }
    }

    buf.writeln('}');
    buf.writeln();

    buf.writeln(
      '/// Registers all typed request and notification handlers from [handler] on [connection].',
    );
    buf.writeln(
      'void $registerFnName(AcpConnection connection, $className handler) {',
    );
    for (final (wireMethod, dartMethod, reqType, resType) in reqRegistrations) {
      final parseReq = _parseExprForDef(reqType, 'raw', "r'\$.params'");
      final encodeRes = _toJsonExprForDef(resType, 'response');
      buf.writeln(
        '  connection.onRequest(${_dartStringLiteral(wireMethod)}, (raw, ctx) async {',
      );
      buf.writeln('    final req = $parseReq;');
      buf.writeln('    final response = await handler.$dartMethod(req, ctx);');
      buf.writeln('    return $encodeRes;');
      buf.writeln('  });');
    }
    for (final (wireMethod, dartMethod, notifType) in notifRegistrations) {
      final parseNotif = _parseExprForDef(notifType, 'raw', "r'\$.params'");
      buf.writeln(
        '  connection.onNotification(${_dartStringLiteral(wireMethod)}, (raw) async {',
      );
      buf.writeln('    final notif = $parseNotif;');
      buf.writeln('    await handler.$dartMethod(notif);');
      buf.writeln('  });');
    }
    buf.writeln('}');
    buf.writeln();
  }

  Map<String, List<_RpcMethodSpec>> _extractRpcMethods() {
    // Prefer top-level `x-methods` (ACP v2) when available; otherwise derive
    // from `x-method` + `x-side` annotations on `$defs` (ACP v1).
    final xMethods = schema['x-methods'];
    if (xMethods is Map<String, Object?>) {
      final result = <String, List<_RpcMethodSpec>>{};
      for (final sideEntry in xMethods.entries) {
        final side = sideEntry.key;
        final methodsMap = sideEntry.value;
        if (methodsMap is! Map<String, Object?>) continue;
        final list = <_RpcMethodSpec>[];
        final sortedKeys = methodsMap.keys.toList()..sort();
        for (final method in sortedKeys) {
          final spec = methodsMap[method];
          if (spec is! Map<String, Object?>) continue;
          final reqRef = spec['request'] as String?;
          final resRef = spec['result'] as String?;
          final notifRef = spec['notification'] as String?;
          list.add(
            _RpcMethodSpec(
              side: side,
              wireMethod: method,
              requestType: reqRef != null ? _refTargetName(reqRef) : null,
              responseType: resRef != null ? _refTargetName(resRef) : null,
              notificationType: notifRef != null
                  ? _refTargetName(notifRef)
                  : null,
            ),
          );
        }
        result[side] = list;
      }
      return result;
    }

    // Derive from x-method / x-side on $defs (v1)
    final grouped = <String, Map<String, _MutableRpcMethodSpec>>{};
    for (final entry in defs.entries) {
      final name = entry.key;
      final raw = entry.value;
      if (raw is! Map<String, Object?>) continue;
      final method = raw['x-method'];
      final side = raw['x-side'];
      if (method is! String || side is! String) continue;
      final sideMap = grouped.putIfAbsent(
        side,
        () => <String, _MutableRpcMethodSpec>{},
      );
      final spec = sideMap.putIfAbsent(
        method,
        () => _MutableRpcMethodSpec(side, method),
      );
      if (name.endsWith('Request')) {
        spec.requestType = name;
      } else if (name.endsWith('Response')) {
        spec.responseType = name;
      } else if (name.endsWith('Notification')) {
        spec.notificationType = name;
      }
    }

    final result = <String, List<_RpcMethodSpec>>{};
    for (final entry in grouped.entries) {
      final sortedMethods = entry.value.keys.toList()..sort();
      result[entry.key] = sortedMethods
          .map((m) => entry.value[m]!.freeze())
          .toList();
    }
    return result;
  }

  // ---------------------------------------------------------------------------
  // Schema Inspection Helpers
  // ---------------------------------------------------------------------------

  bool _isEmptyOpaqueSchema(Map<String, Object?> s) {
    final structuralKeys = s.keys.where(
      (k) =>
          k != 'description' &&
          k != 'title' &&
          k != 'default' &&
          k != 'examples' &&
          !k.startsWith('x-'),
    );
    return structuralKeys.isEmpty;
  }

  List<Map<String, Object?>>? _getUnionBranches(Map<String, Object?> s) {
    final raw = s['oneOf'] ?? s['anyOf'];
    if (raw is! List || raw.isEmpty) return null;
    return raw.whereType<Map<String, Object?>>().toList();
  }

  bool _isStringEnumBranches(List<Map<String, Object?>> branches) {
    var constCount = 0;
    for (final b in branches) {
      if (b['const'] is String) {
        constCount++;
        continue;
      }
      // Open string enum catch-all branch: {"type": "string", ...} without properties/const
      if (b['type'] == 'string' &&
          !b.containsKey('properties') &&
          !b.containsKey('const')) {
        continue;
      }
      return false;
    }
    return constCount > 0;
  }

  bool _isIntEnumBranches(List<Map<String, Object?>> branches) {
    var constCount = 0;
    for (final b in branches) {
      if (b['const'] is int) {
        constCount++;
        continue;
      }
      if (b['type'] == 'integer' &&
          !b.containsKey('properties') &&
          !b.containsKey('const')) {
        continue;
      }
      return false;
    }
    return constCount > 0;
  }

  String? _detectDiscriminatorKey(
    Map<String, Object?> schemaMap,
    List<Map<String, Object?>> branches,
  ) {
    final disc = schemaMap['discriminator'];
    if (disc is Map<String, Object?> && disc['propertyName'] is String) {
      return disc['propertyName'] as String;
    }

    final counts = <String, int>{};
    for (final b in branches) {
      final props = b['properties'];
      if (props is! Map<String, Object?>) continue;
      for (final entry in props.entries) {
        final v = entry.value;
        if (v is Map<String, Object?> && v['const'] is String) {
          counts[entry.key] = (counts[entry.key] ?? 0) + 1;
        }
      }
    }
    if (counts.isEmpty) return null;

    // Pick the single discriminator key with the highest count.
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final bestKey = sorted.first.key;
    // Guard against false positives if a branch uses an incompatible const key.
    final taggedCount = sorted.first.value;
    if (taggedCount == 0) return null;
    // Ensure non-tagged branches are either catch-all `other`/`none` or ref fallbacks
    // (like AuthMethod, McpServer, SetSessionConfigOptionRequest, MultiSelectItems).
    // If there are multiple untagged ref branches and only 1 tagged branch, check carefully:
    // MultiSelectItems has tagged({'type':'string'})+ref(StringMultiSelectItems), other, and ref(TitledMultiSelectItems) -> works great as taggedUnion!
    return bestKey;
  }

  bool _isCatchAllOtherBranch(Map<String, Object?> branch, String discKey) {
    final title = (branch['title'] as String?)?.toLowerCase();
    if (title == 'other') {
      final props = branch['properties'] as Map<String, Object?>?;
      if (props == null ||
          (props.length == 1 && props.containsKey(discKey)) ||
          (props.containsKey(discKey) &&
              !props.values.any((v) => v is Map && v.containsKey('const')))) {
        return true;
      }
    }
    // Also detect `{ properties: { <discKey>: { not: ... } } }`
    final props = branch['properties'] as Map<String, Object?>?;
    if (props != null && props.length == 1 && props.containsKey(discKey)) {
      final discProp = props[discKey];
      if (discProp is Map<String, Object?> &&
          !discProp.containsKey('const') &&
          (discProp.containsKey('not') || discProp['type'] == 'string')) {
        return true;
      }
    }
    return false;
  }

  String? _extractTagConst(Map<String, Object?> branch, String discKey) {
    final props = branch['properties'];
    if (props is! Map<String, Object?>) return null;
    final p = props[discKey];
    if (p is Map<String, Object?> && p['const'] is String) {
      return p['const'] as String;
    }
    return null;
  }

  String? _extractBranchRef(Map<String, Object?> branch) {
    if (branch[r'$ref'] is String) {
      return _refTargetName(branch[r'$ref'] as String);
    }
    return _extractSingleAllOfRef(branch);
  }

  List<_FieldSpec> _extractBranchInlineFields(
    Map<String, Object?> branch, {
    Set<String> excludeKeys = const <String>{},
  }) {
    if (!branch.containsKey('properties')) return const <_FieldSpec>[];
    return _buildObjectFields(branch, excludeKeys: excludeKeys);
  }

  String? _extractSingleAllOfRef(Map<String, Object?> s) {
    final allOf = s['allOf'];
    if (allOf is List && allOf.length == 1) {
      final first = allOf.first;
      if (first is Map<String, Object?> && first[r'$ref'] is String) {
        return _refTargetName(first[r'$ref'] as String);
      }
    }
    return null;
  }

  Set<String> _requiredKeysForRef(String refName) {
    final raw = defs[refName];
    if (raw is! Map<String, Object?>) return const <String>{};
    return _stringSet(raw['required']);
  }

  Set<String> _keysToOmitForDelegatedRef(
    String refName,
    Set<String> parentKeys,
  ) {
    if (parentKeys.isEmpty) return const <String>{};
    final raw = defs[refName];
    if (raw is! Map<String, Object?>) return parentKeys;
    final refProps =
        (raw['properties'] as Map<String, Object?>?) ??
        const <String, Object?>{};
    return parentKeys.where((k) => !refProps.containsKey(k)).toSet();
  }

  String _primitiveTypeForSchema(Map<String, Object?> s) {
    final t = s['type'];
    return switch (t) {
      'string' => 'String',
      'integer' => 'int',
      'number' => 'double',
      'boolean' => 'bool',
      'array' => 'List<Object?>',
      'object' => 'Map<String, Object?>',
      _ => 'Object?',
    };
  }
}

final class _TaggedVariant {
  const _TaggedVariant({
    required this.className,
    required this.tagValue,
    required this.refName,
    required this.inlineFields,
    required this.description,
    required this.isNullTagVariant,
  });

  final String className;
  final String? tagValue;
  final String? refName;
  final List<_FieldSpec> inlineFields;
  final String? description;
  final bool isNullTagVariant;
}

enum _UntaggedKind {
  nullValue,
  boolValue,
  intValue,
  doubleValue,
  stringValue,
  listValue,
  refObject,
  inlineObject,
  anyValue,
}

final class _UntaggedVariant {
  const _UntaggedVariant({
    required this.className,
    required this.kind,
    this.refName,
    this.listItemType,
    this.inlineFields = const <_FieldSpec>[],
    this.requiredKeys = const <String>{},
    this.description,
  });

  final String className;
  final _UntaggedKind kind;
  final String? refName;
  final _TypeInfo? listItemType;
  final List<_FieldSpec> inlineFields;
  final Set<String> requiredKeys;
  final String? description;
}

final class _RpcMethodSpec {
  const _RpcMethodSpec({
    required this.side,
    required this.wireMethod,
    this.requestType,
    this.responseType,
    this.notificationType,
  });

  final String side;
  final String wireMethod;
  final String? requestType;
  final String? responseType;
  final String? notificationType;
}

final class _MutableRpcMethodSpec {
  _MutableRpcMethodSpec(this.side, this.wireMethod);

  final String side;
  final String wireMethod;
  String? requestType;
  String? responseType;
  String? notificationType;

  _RpcMethodSpec freeze() => _RpcMethodSpec(
    side: side,
    wireMethod: wireMethod,
    requestType: requestType,
    responseType: responseType,
    notificationType: notificationType,
  );
}

// -----------------------------------------------------------------------------
// String & Identifier Helpers
// -----------------------------------------------------------------------------

String _refTargetName(String ref) => ref.split('/').last;

Set<String> _stringSet(Object? raw) {
  if (raw is! List) return const <String>{};
  return raw.whereType<String>().toSet();
}

String _sanitizeFieldName(String wireName) {
  if (wireName == '_meta') return 'meta';
  var cleaned = wireName.replaceAll(RegExp(r'^_+'), '');
  if (cleaned.isEmpty) cleaned = 'field';
  final camel = _toCamelCase(cleaned, isEnumMember: false);
  if (_dartKeywords.contains(camel)) {
    return '${camel}Value';
  }
  return camel;
}

String _rpcDartMethodName(String wireMethod) {
  final stripped = wireMethod.replaceAll(RegExp(r'^\$/'), '');
  final camel = _toCamelCase(stripped, isEnumMember: false);
  if (_dartKeywords.contains(camel)) {
    return '${camel}Method';
  }
  return camel;
}

String _toCamelCase(String input, {required bool isEnumMember}) {
  final words = _splitWords(input);
  if (words.isEmpty) return 'value';
  final buf = StringBuffer();
  for (var i = 0; i < words.length; i++) {
    final w = words[i];
    if (i == 0) {
      buf.write(w.toLowerCase());
    } else {
      buf.write(w[0].toUpperCase());
      buf.write(w.substring(1).toLowerCase());
    }
  }
  var result = buf.toString();
  if (RegExp(r'^[0-9]').hasMatch(result)) {
    result = 'v$result';
  }
  if (_dartKeywords.contains(result)) {
    return isEnumMember ? '${result}Value' : '${result}Field';
  }
  return result;
}

String _toPascalCase(String input) {
  final words = _splitWords(input);
  if (words.isEmpty) return 'Variant';
  final buf = StringBuffer();
  for (final w in words) {
    buf.write(w[0].toUpperCase());
    buf.write(w.substring(1).toLowerCase());
  }
  var result = buf.toString();
  if (RegExp(r'^[0-9]').hasMatch(result)) {
    result = 'V$result';
  }
  return result;
}

List<String> _splitWords(String input) {
  // Insert space between camelCase boundaries, then split on non-alphanumeric chars.
  final spaced = input.replaceAllMapped(
    RegExp(r'([a-z0-9])([A-Z])'),
    (m) => '${m.group(1)} ${m.group(2)}',
  );
  return spaced
      .split(RegExp(r'[^A-Za-z0-9]+'))
      .where((w) => w.isNotEmpty)
      .toList();
}

String _uniqueName(String base, Set<String> used) {
  var candidate = base;
  var i = 2;
  while (used.contains(candidate)) {
    candidate = '$base$i';
    i++;
  }
  used.add(candidate);
  return candidate;
}

String _dartStringLiteral(String value) {
  final escaped = value
      .replaceAll(r'\', r'\\')
      .replaceAll("'", r"\'")
      .replaceAll(r'$', r'\$')
      .replaceAll('\n', r'\n')
      .replaceAll('\r', r'\r')
      .replaceAll('\t', r'\t');
  return "'$escaped'";
}

void _emitDocComment(
  StringBuffer buf,
  String? description, {
  String indent = '',
}) {
  if (description == null || description.trim().isEmpty) return;
  // Convert Rustdoc intra-doc link syntax `[`Symbol`]` (not followed by `(url)`)
  // to plain code spans so `dart doc` emits zero unresolved reference warnings.
  final normalized = description.replaceAllMapped(
    RegExp(r'\[`([^`]+)`\](?!\()'),
    (m) => '`${m.group(1)}`',
  );
  final lines = normalized.trimRight().split('\n');
  for (final line in lines) {
    final trimmed = line.trimRight();
    if (trimmed.isEmpty) {
      buf.writeln('$indent///');
    } else {
      buf.writeln('$indent/// $trimmed');
    }
  }
}
