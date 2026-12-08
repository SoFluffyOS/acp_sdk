import 'package:jaspr_content/jaspr_content.dart';
import 'package:path/path.dart' as p;

/// Rewrites relative `.md` links (which work natively on GitHub) into clean
/// `/docs/...` routes while pre-rendering with Jaspr.
class MarkdownLinksExtension implements PageExtension {
  const MarkdownLinksExtension();

  @override
  Future<List<Node>> apply(Page page, List<Node> nodes) async => [
    for (final node in nodes) _rewrite(node, page.path),
  ];

  Node _rewrite(Node node, String pagePath) {
    if (node is! ElementNode) return node;

    final attributes = {...node.attributes};
    if (attributes['href'] case final href? when node.tag == 'a') {
      attributes['href'] = routeFor(href, pagePath);
    }

    return ElementNode(node.tag, attributes, [
      for (final child in node.children ?? const <Node>[])
        _rewrite(child, pagePath),
    ]);
  }

  static String routeFor(String href, String pagePath) {
    if (_isExternal(href)) return href;
    final (target, fragment) = _splitFragment(href);
    if (!target.endsWith('.md')) return href;

    final resolved = p.posix.normalize(
      p.posix.join(p.posix.dirname(pagePath), target),
    );
    final withoutExtension = resolved.substring(
      0,
      resolved.length - '.md'.length,
    );
    final route = switch (withoutExtension) {
      'index' => '/',
      final path when path.endsWith('/index') =>
        '/${path.substring(0, path.length - '/index'.length)}',
      final path => '/$path',
    };
    return '$route$fragment';
  }

  static bool _isExternal(String href) =>
      href.startsWith('/') ||
      href.startsWith('#') ||
      href.contains('://') ||
      href.startsWith('mailto:');

  static (String, String) _splitFragment(String href) {
    final hash = href.indexOf('#');
    if (hash < 0) return (href, '');
    return (href.substring(0, hash), href.substring(hash));
  }
}
