import 'package:test/test.dart';

import '../tool/package_release.dart';

void main() {
  group('nextPackageVersion', () {
    test('follows the default track when it moves', () {
      expect(
        nextPackageVersion(current: '1.37.0', defaultTrackVersion: '1.39.0'),
        '1.39.0',
      );
      expect(
        nextPackageVersion(current: '1.37.0+2', defaultTrackVersion: '1.39.0'),
        '1.39.0',
      );
    });

    test('takes the next build when only another track moved', () {
      expect(
        nextPackageVersion(current: '1.39.0', defaultTrackVersion: '1.39.0'),
        '1.39.0+1',
      );
      expect(
        nextPackageVersion(current: '1.39.0+1', defaultTrackVersion: '1.39.0'),
        '1.39.0+2',
      );
    });

    test('keeps a pre-release of the default track', () {
      expect(
        nextPackageVersion(
          current: '1.39.0',
          defaultTrackVersion: '1.40.0-beta.1',
        ),
        '1.40.0-beta.1',
      );
    });
  });

  group('addChangelogEntry', () {
    const changes = <TrackChange>[
      (track: 'v1', from: 'schema-v1.37.0', to: 'schema-v1.39.0'),
      (track: 'v2', from: null, to: 'schema-v2.0.0-beta.8'),
    ];

    test('puts the entry for the version on top, naming each track', () {
      final changelog = addChangelogEntry(
        '## 1.37.0\n\n- Initial release.\n',
        version: '1.39.0',
        changes: changes,
        repo: 'agentclientprotocol/agent-client-protocol',
      );

      expect(changelog, startsWith('## 1.39.0\n\n'));
      expect(changelog, contains('`v1`: `schema-v1.37.0` -> `schema-v1.39.0`'));
      expect(changelog, contains('`v2`: `schema-v2.0.0-beta.8`'));
      expect(
        changelog,
        contains(
          '(https://github.com/agentclientprotocol/agent-client-protocol'
          '/releases/tag/schema-v1.39.0)',
        ),
      );
      expect(changelog, endsWith('## 1.37.0\n\n- Initial release.\n'));
    });

    test('leaves a changelog that has the version alone', () {
      const existing = '## 1.39.0\n\n- Written by hand.\n';

      final changelog = addChangelogEntry(
        existing,
        version: '1.39.0',
        changes: changes,
        repo: 'agentclientprotocol/agent-client-protocol',
      );

      expect(changelog, existing);
    });
  });
}
