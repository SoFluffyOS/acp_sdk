import 'package:jaspr_content/jaspr_content.dart';

/// Populates `<title>` and `<meta name="description">` automatically from each
/// Markdown page's first `#` heading and opening paragraph.
class PageMetaExtension implements PageExtension {
  const PageMetaExtension();

  static const siteName = 'acp_sdk docs';
  static const _maxDescription = 160;

  @override
  Future<List<Node>> apply(Page page, List<Node> nodes) async {
    final heading = _first(nodes, 'h1');
    final paragraph = _first(nodes, 'p');
    final pageData = page.data.page;
    final headingText = _clean(heading?.innerText ?? '');

    page.apply(
      data: {
        'page': {
          'lang': 'en',
          if (pageData['title'] == null) 'title': titleFor(headingText),
          if (pageData['description'] == null && paragraph != null)
            'description': describe(paragraph.innerText),
        },
      },
    );
    return nodes;
  }

  static String titleFor(String heading) {
    if (heading.isEmpty || heading == 'acp_sdk') return siteName;
    return '$heading · $siteName';
  }

  static String describe(String text) {
    final line = _clean(text);
    if (line.length <= _maxDescription) return line;
    final cut = line.substring(0, _maxDescription);
    final space = cut.lastIndexOf(' ');
    return '${cut.substring(0, space > 0 ? space : cut.length)}…';
  }

  static ElementNode? _first(List<Node> nodes, String tag) {
    for (final node in nodes) {
      if (node is ElementNode && node.tag == tag) return node;
    }
    return null;
  }

  static String _clean(String text) => text
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
