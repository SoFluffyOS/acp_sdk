// The package version and changelog entry a schema sync publishes with, so
// every synced change can go to pub.dev as it is.

/// One schema track moved to a new upstream release.
typedef TrackChange = ({String track, String? from, String to});

final RegExp _packageVersion = RegExp(
  r'^(\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?)(?:\+(\d+))?$',
);

/// The version to publish after a sync, given the [current] package version
/// and the version of the default track's release ([defaultTrackVersion],
/// such as `1.39.0`).
///
/// The package follows the default track. When that track did not move but
/// another one did, the same version is already on pub.dev, so the next
/// build number is used instead: `1.39.0` becomes `1.39.0+1`.
String nextPackageVersion({
  required String current,
  required String defaultTrackVersion,
}) {
  final match = _packageVersion.firstMatch(current.trim());
  if (match == null) {
    return defaultTrackVersion;
  }

  final currentRelease = match.group(1);
  if (currentRelease != defaultTrackVersion) {
    return defaultTrackVersion;
  }

  final build = int.tryParse(match.group(2) ?? '') ?? 0;
  return '$defaultTrackVersion+${build + 1}';
}

/// [changelog] with an entry for [version] at the top, listing [changes];
/// unchanged when it already has one.
String addChangelogEntry(
  String changelog, {
  required String version,
  required List<TrackChange> changes,
  required String repo,
}) {
  final heading = '## $version';
  final hasEntry = changelog.split('\n').any((line) => line.trim() == heading);
  if (hasEntry) {
    return changelog;
  }

  final tracks = [
    for (final change in changes)
      '`${change.track}`: ${switch (change.from) {
        final from? => '`$from` -> ',
        null => '',
      }}`${change.to}`',
  ];
  final notes = [
    for (final change in changes)
      '[`${change.to}`](https://github.com/$repo/releases/tag/${change.to})',
  ];
  final entry = [
    heading,
    '',
    '- Synced with upstream ACP schema releases: ${tracks.join(', ')}.',
    '- Regenerated the Dart models, unions, enums and typed RPC clients and '
        'handlers for the updated tracks.',
    '- Unstable tracks can change incompatibly between upstream releases. '
        'Read the release notes before upgrading: ${notes.join(', ')}.',
    '',
    '',
  ].join('\n');

  return '$entry${changelog.trimLeft()}';
}
