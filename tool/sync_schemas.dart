// Syncs all official Agent Client Protocol (ACP) schema tracks from GitHub
// Releases into `schemas/` and updates `schemas/manifest.json`.
//
// Usage:
//   dart run tool/sync_schemas.dart
//   dart run tool/sync_schemas.dart --tag schema-v1.36.1
//   dart run tool/sync_schemas.dart --dry-run

import 'dart:convert';
import 'dart:io';

import 'package_release.dart';

const String _defaultRepo = 'agentclientprotocol/agent-client-protocol';
final RegExp _schemaTagRegex = RegExp(
  r'^schema-v(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?$',
);

final class _SemVer implements Comparable<_SemVer> {
  const _SemVer({
    required this.major,
    required this.minor,
    required this.patch,
    required this.preRelease,
    required this.rawTag,
  });

  final int major;
  final int minor;
  final int patch;
  final String? preRelease;
  final String rawTag;

  static _SemVer? tryParse(String tag) {
    final match = _schemaTagRegex.firstMatch(tag);
    if (match == null) return null;
    return _SemVer(
      major: int.parse(match.group(1)!),
      minor: int.parse(match.group(2)!),
      patch: int.parse(match.group(3)!),
      preRelease: match.group(4),
      rawTag: tag,
    );
  }

  @override
  int compareTo(_SemVer other) {
    if (major != other.major) return major.compareTo(other.major);
    if (minor != other.minor) return minor.compareTo(other.minor);
    if (patch != other.patch) return patch.compareTo(other.patch);
    final a = preRelease;
    final b = other.preRelease;
    if (a == null && b == null) return 0;
    // Stable release has higher precedence than any pre-release.
    if (a == null) return 1;
    if (b == null) return -1;
    final aParts = a.split('.');
    final bParts = b.split('.');
    final minLen = aParts.length < bParts.length
        ? aParts.length
        : bParts.length;
    for (var i = 0; i < minLen; i++) {
      final ai = int.tryParse(aParts[i]);
      final bi = int.tryParse(bParts[i]);
      int cmp;
      if (ai != null && bi != null) {
        cmp = ai.compareTo(bi);
      } else if (ai != null) {
        cmp = -1;
      } else if (bi != null) {
        cmp = 1;
      } else {
        cmp = aParts[i].compareTo(bParts[i]);
      }
      if (cmp != 0) return cmp;
    }
    return aParts.length.compareTo(bParts.length);
  }
}

final class _ReleaseCandidate {
  const _ReleaseCandidate({required this.version, required this.assets});

  final _SemVer version;
  final Map<String, String> assets;
}

Future<void> main(List<String> args) async {
  String repo = _defaultRepo;
  String? explicitTag;
  var dryRun = false;

  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (arg == '--dry-run') {
      dryRun = true;
    } else if (arg == '--repo' && i + 1 < args.length) {
      repo = args[++i];
    } else if (arg == '--tag' && i + 1 < args.length) {
      explicitTag = args[++i].trim();
      if (explicitTag.isEmpty) explicitTag = null;
    } else if (arg == '--help' || arg == '-h') {
      stdout.writeln(
        'Usage: dart run tool/sync_schemas.dart [--repo owner/name] [--tag schema-vX.Y.Z] [--dry-run]',
      );
      return;
    }
  }

  final client = HttpClient()..userAgent = 'acp_sdk-dart-schema-sync/1.0';
  final token = Platform.environment['GITHUB_TOKEN']?.trim();

  try {
    final manifestFile = File('schemas/manifest.json');
    final existingManifest = manifestFile.existsSync()
        ? jsonDecode(manifestFile.readAsStringSync()) as Map<String, Object?>
        : <String, Object?>{};
    final existingTracks =
        (existingManifest['tracks'] as Map<String, Object?>?) ??
        <String, Object?>{};

    final latestByMajor = <int, _ReleaseCandidate>{};

    if (explicitTag != null) {
      final release = await _fetchJson(
        client,
        Uri.parse(
          'https://api.github.com/repos/$repo/releases/tags/$explicitTag',
        ),
        token: token,
      );
      if (release is! Map<String, Object?>) {
        throw StateError('Unexpected response for tag $explicitTag');
      }
      final candidate = _parseCandidate(release);
      if (candidate == null) {
        throw StateError(
          'Tag $explicitTag is not a valid schema-vX.Y.Z release',
        );
      }
      latestByMajor[candidate.version.major] = candidate;
    } else {
      for (var page = 1; page <= 5; page++) {
        final uri = Uri.parse(
          'https://api.github.com/repos/$repo/releases?per_page=100&page=$page',
        );
        final payload = await _fetchJson(client, uri, token: token);
        if (payload is! List || payload.isEmpty) break;
        for (final item in payload) {
          if (item is! Map<String, Object?>) continue;
          if (item['draft'] == true) continue;
          final candidate = _parseCandidate(item);
          if (candidate == null) continue;
          final current = latestByMajor[candidate.version.major];
          if (current == null ||
              candidate.version.compareTo(current.version) > 0) {
            latestByMajor[candidate.version.major] = candidate;
          }
        }
        if (payload.length < 100) break;
      }
    }

    if (latestByMajor.isEmpty) {
      stderr.writeln('No schema-v* releases found in $repo.');
      exitCode = 1;
      return;
    }

    final updatedTracks = Map<String, Object?>.of(existingTracks);
    final changes = <String>[];
    final trackChanges = <TrackChange>[];

    final sortedMajors = latestByMajor.keys.toList()..sort();
    for (final major in sortedMajors) {
      final candidate = latestByMajor[major]!;
      final trackKey = 'v$major';
      final previous = existingTracks[trackKey] as Map<String, Object?>?;
      final previousTag = previous?['tag'] as String?;

      final hasStable =
          candidate.assets.containsKey('schema.json') &&
          candidate.assets.containsKey('meta.json');
      final hasUnstable =
          candidate.assets.containsKey('schema.unstable.json') &&
          candidate.assets.containsKey('meta.unstable.json');

      if (!hasStable && !hasUnstable) {
        stdout.writeln(
          'Skipping $trackKey (${candidate.version.rawTag}): no schema assets attached.',
        );
        continue;
      }

      final trackDir = Directory('schemas/$trackKey');
      final stableMissing =
          hasStable &&
          (!File('schemas/$trackKey/schema.json').existsSync() ||
              !File('schemas/$trackKey/meta.json').existsSync());
      final unstableMissing =
          hasUnstable &&
          (!File('schemas/$trackKey/schema.unstable.json').existsSync() ||
              !File('schemas/$trackKey/meta.unstable.json').existsSync());

      if (previousTag == candidate.version.rawTag &&
          !stableMissing &&
          !unstableMissing) {
        stdout.writeln('Track $trackKey is up to date ($previousTag).');
        continue;
      }

      stdout.writeln(
        'Updating track $trackKey: ${previousTag ?? 'none'} -> ${candidate.version.rawTag}',
      );
      changes.add(
        '$trackKey: ${previousTag ?? 'new'} -> ${candidate.version.rawTag}',
      );
      trackChanges.add((
        track: trackKey,
        from: previousTag,
        to: candidate.version.rawTag,
      ));

      if (!dryRun) {
        trackDir.createSync(recursive: true);
        final filesToFetch = <String>[
          if (hasStable) ...['schema.json', 'meta.json'],
          if (hasUnstable) ...['schema.unstable.json', 'meta.unstable.json'],
        ];
        for (final assetName in filesToFetch) {
          final url = candidate.assets[assetName]!;
          final bytes = await _downloadBytes(
            client,
            Uri.parse(url),
            token: token,
          );
          File('schemas/$trackKey/$assetName').writeAsBytesSync(bytes);
        }
      }

      updatedTracks[trackKey] = <String, Object?>{
        'major': major,
        'tag': candidate.version.rawTag,
        if (hasStable)
          'stable': <String, Object?>{
            'schema': 'schemas/$trackKey/schema.json',
            'meta': 'schemas/$trackKey/meta.json',
          },
        if (hasUnstable)
          'unstable': <String, Object?>{
            'schema': 'schemas/$trackKey/schema.unstable.json',
            'meta': 'schemas/$trackKey/meta.unstable.json',
          },
      };
    }

    // Sort tracks by major version so manifest.json is deterministic.
    final sortedTrackKeys = updatedTracks.keys.toList()
      ..sort((a, b) {
        final am =
            ((updatedTracks[a] as Map<String, Object?>)['major'] as int?) ?? 0;
        final bm =
            ((updatedTracks[b] as Map<String, Object?>)['major'] as int?) ?? 0;
        return am.compareTo(bm);
      });
    final orderedTracks = <String, Object?>{
      for (final k in sortedTrackKeys) k: updatedTracks[k],
    };

    final defaultTrack =
        (existingManifest['defaultTrack'] as String?) ??
        (orderedTracks.containsKey('v1') ? 'v1' : sortedTrackKeys.first);

    final newManifest = <String, Object?>{
      'repository': repo,
      'defaultTrack': defaultTrack,
      'tracks': orderedTracks,
    };

    if (!dryRun && changes.isNotEmpty) {
      const encoder = JsonEncoder.withIndent('  ');
      manifestFile.writeAsStringSync('${encoder.convert(newManifest)}\n');
      final version = _syncPubspecVersion(
        orderedTracks[defaultTrack] as Map<String, Object?>?,
      );
      if (version != null) {
        _syncChangelog(version, trackChanges, repo);
      }
    }

    final summary = changes.isEmpty
        ? 'All schema tracks are already up to date.'
        : changes.join(', ');
    stdout.writeln(summary);

    final githubOutput = Platform.environment['GITHUB_OUTPUT'];
    if (githubOutput != null && githubOutput.isNotEmpty) {
      File(githubOutput).writeAsStringSync(
        'changed=${changes.isNotEmpty}\nsummary=$summary\n',
        mode: FileMode.append,
      );
    }
  } finally {
    client.close(force: true);
  }
}

/// Moves the `pubspec.yaml` version to the next one to publish: the default
/// track's schema tag (e.g., `schema-v1.37.0` -> `version: 1.37.0`), or the
/// next build of it when only another track changed. Returns that version,
/// or null when there is no pubspec or tag to go by.
String? _syncPubspecVersion(Map<String, Object?>? defaultTrackData) {
  final tag = defaultTrackData?['tag'];
  if (tag is! String) return null;
  final parsed = _SemVer.tryParse(tag);
  if (parsed == null) return null;
  final trackVersion =
      '${parsed.major}.${parsed.minor}.${parsed.patch}'
      '${parsed.preRelease != null ? '-${parsed.preRelease}' : ''}';
  final pubspecFile = File('pubspec.yaml');
  if (!pubspecFile.existsSync()) return null;
  final current = pubspecFile.readAsStringSync();
  final versionLine = RegExp(r'^version:\s*([^\s]+)', multiLine: true);
  final currentVersion = versionLine.firstMatch(current)?.group(1) ?? '';
  final targetVersion = nextPackageVersion(
    current: currentVersion,
    defaultTrackVersion: trackVersion,
  );
  final updated = current.replaceFirst(versionLine, 'version: $targetVersion');
  if (updated != current) {
    pubspecFile.writeAsStringSync(updated);
    stdout.writeln('Updated pubspec.yaml version to $targetVersion.');
  }
  return targetVersion;
}

/// Adds the `CHANGELOG.md` entry for [version], which `dart pub publish`
/// requires.
void _syncChangelog(String version, List<TrackChange> changes, String repo) {
  final changelogFile = File('CHANGELOG.md');
  final current = changelogFile.existsSync()
      ? changelogFile.readAsStringSync()
      : '';
  final updated = addChangelogEntry(
    current,
    version: version,
    changes: changes,
    repo: repo,
  );
  if (updated != current) {
    changelogFile.writeAsStringSync(updated);
    stdout.writeln('Added the CHANGELOG.md entry for $version.');
  }
}

_ReleaseCandidate? _parseCandidate(Map<String, Object?> release) {
  final tag = release['tag_name'];
  if (tag is! String) return null;
  final version = _SemVer.tryParse(tag);
  if (version == null) return null;

  final assetsList = release['assets'];
  final assets = <String, String>{};
  if (assetsList is List) {
    for (final rawAsset in assetsList) {
      if (rawAsset is! Map<String, Object?>) continue;
      final name = rawAsset['name'];
      final url = rawAsset['browser_download_url'];
      if (name is String && url is String) {
        assets[name] = url;
      }
    }
  }
  return _ReleaseCandidate(version: version, assets: assets);
}

Future<Object?> _fetchJson(HttpClient client, Uri uri, {String? token}) async {
  final bytes = await _downloadBytes(
    client,
    uri,
    token: token,
    accept: 'application/vnd.github+json',
  );
  return jsonDecode(utf8.decode(bytes));
}

Future<List<int>> _downloadBytes(
  HttpClient client,
  Uri uri, {
  String? token,
  String accept = 'application/octet-stream',
}) async {
  final request = await client.getUrl(uri);
  request.headers.set(HttpHeaders.acceptHeader, accept);
  request.headers.set('X-GitHub-Api-Version', '2022-11-28');
  if (token != null && token.isNotEmpty && uri.host == 'api.github.com') {
    request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
  }
  final response = await request.close();
  final chunks = <int>[];
  await for (final chunk in response) {
    chunks.addAll(chunk);
  }
  if (response.statusCode < 200 || response.statusCode >= 300) {
    throw HttpException(
      'HTTP ${response.statusCode} fetching $uri: ${utf8.decode(chunks, allowMalformed: true)}',
      uri: uri,
    );
  }
  return chunks;
}
