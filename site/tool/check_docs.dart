import 'dart:io';

import 'package:path/path.dart' as p;

/// Validates every relative link in `../docs` and every route in `web/llms.txt`
/// before building the static Jaspr site.
void main() {
  final repoRoot = p.normalize(p.join(Directory.current.path, '..'));
  final docsDir = p.join(repoRoot, 'docs');
  final problems = <String>[];

  final pages = Directory(docsDir)
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.md'))
      .toList();

  final linkPattern = RegExp(r'!?\[[^\]]*\]\(([^)\s]+)(?:\s+"[^"]*")?\)');
  for (final page in pages) {
    final relative = p.relative(page.path, from: docsDir);
    final text = page.readAsStringSync();
    for (final match in linkPattern.allMatches(text)) {
      final target = match.group(1) ?? '';
      final problem = _checkTarget(target, page, docsDir);
      if (problem != null) {
        problems.add('$relative: $problem ($target)');
      }
    }
  }

  final llmsFile = File(p.join(Directory.current.path, 'web', 'llms.txt'));
  if (!llmsFile.existsSync()) {
    problems.add('site/web/llms.txt is missing');
  } else {
    final routePattern = RegExp(
      r'\]\((?:https://agentclientprotocol\.sofluffy\.io)?/docs([^)#]*)\)',
    );
    for (final match in routePattern.allMatches(llmsFile.readAsStringSync())) {
      final sub = match.group(1) ?? '';
      final pagePath = sub.isEmpty ? 'index' : sub.substring(1);
      final exists =
          File(p.join(docsDir, '$pagePath.md')).existsSync() ||
          File(p.join(docsDir, pagePath, 'index.md')).existsSync();
      if (!exists) {
        problems.add('site/web/llms.txt: missing page (/docs$sub)');
      }
    }
  }

  final sitemapFile = File(
    p.join(Directory.current.path, 'web', 'sitemap.xml'),
  );
  if (!sitemapFile.existsSync()) {
    problems.add('site/web/sitemap.xml is missing');
  }

  if (problems.isEmpty) {
    stdout.writeln('Docs check OK: ${pages.length} Markdown pages verified.');
    return;
  }

  for (final problem in problems) {
    stderr.writeln(problem);
  }
  exitCode = 1;
}

String? _checkTarget(String target, File page, String docsDir) {
  if (target.isEmpty ||
      target.contains('://') ||
      target.startsWith('mailto:') ||
      target.startsWith('#')) {
    return null;
  }
  if (target.startsWith('/')) {
    return 'use a relative .md link so it works on GitHub too';
  }
  final hash = target.indexOf('#');
  final filePart = hash < 0 ? target : target.substring(0, hash);
  if (filePart.isEmpty) return null;
  final resolved = p.normalize(p.join(p.dirname(page.path), filePart));
  if (!File(resolved).existsSync()) {
    return 'broken relative link -> ${p.relative(resolved, from: docsDir)}';
  }
  return null;
}
