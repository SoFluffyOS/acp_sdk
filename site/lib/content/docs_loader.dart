import 'dart:io';

import 'package:jaspr_content/jaspr_content.dart';
import 'package:path/path.dart' as p;

/// Loads Markdown files from [directory] (`../docs`) and serves them under
/// `/[prefix]/...` so the landing page owns `/` without copying any `.md` files.
final class DocsLoader extends RouteLoaderBase<MemoryPageSource> {
  DocsLoader(this.directory, {this.prefix = 'docs'});

  final String directory;
  final String prefix;

  @override
  Future<List<MemoryPageSource>> loadPageSources() async {
    final root = Directory(directory);
    if (!root.existsSync()) return const <MemoryPageSource>[];

    final files =
        root
            .listSync(recursive: true)
            .whereType<File>()
            .where((f) => f.path.endsWith('.md'))
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));

    final sources = <MemoryPageSource>[];
    for (final file in files) {
      final rel = p.relative(file.path, from: root.path).replaceAll(r'\', '/');
      final segments = p.posix.split(rel);
      if (segments.any((s) => s.startsWith('_') || s.startsWith('.'))) {
        continue;
      }
      final routePath = p.posix.join(prefix, rel);
      sources.add(
        MemoryPageSource(
          MemoryPage(path: routePath, content: file.readAsStringSync()),
          routePath,
          this,
        ),
      );
    }
    return sources;
  }
}
