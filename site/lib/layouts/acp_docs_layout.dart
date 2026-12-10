import 'package:acp_sdk_docs/landing/site_links.dart';
import 'package:jaspr/dom.dart' as dom;
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_content/jaspr_content.dart';

/// Docs layout aligning `jaspr_content` with the official Agent Client Protocol
/// typography (`Lora` headings, `Public Sans` body, `JetBrains Mono` code) and
/// surface palette (`#F8F8F6` light / `#12141A` dark, `#0084D1` / `#00BCFF`).
class AcpDocsLayout extends DocsLayout {
  const AcpDocsLayout({super.sidebar, super.header, super.footer});

  @override
  Iterable<Component> buildHead(Page page) sync* {
    yield* super.buildHead(page);
    yield dom.link(rel: 'canonical', href: '${SiteLinks.origin}${page.url}');
    yield dom.meta(
      attributes: {'property': 'og:url'},
      content: '${SiteLinks.origin}${page.url}',
    );
    yield const dom.link(
      rel: 'preconnect',
      href: 'https://fonts.googleapis.com',
    );
    yield const dom.link(
      rel: 'preconnect',
      href: 'https://fonts.gstatic.com',
      attributes: {'crossorigin': ''},
    );
    yield const dom.link(
      rel: 'stylesheet',
      href:
          'https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;500;600&family=Lora:ital,wght@0,500;0,600;0,700;1,400&family=Public+Sans:wght@400;500;600;700&display=swap',
    );
    yield const dom.link(rel: 'stylesheet', href: '/docs.css');
    yield const dom.link(
      rel: 'icon',
      type: 'image/svg+xml',
      href: SiteLinks.logo,
    );
    yield const dom.meta(
      attributes: {'property': 'og:type'},
      content: 'article',
    );
    yield const dom.meta(
      attributes: {'property': 'og:site_name'},
      content: 'acp_sdk',
    );
    yield const dom.meta(name: 'theme-color', content: '#12141A');
  }

  @override
  Component buildBody(Page page, Component child) => dom.div([
    const dom.a(classes: 'skip', href: '#content', [
      Component.text('Skip to content'),
    ]),
    super.buildBody(
      page.copy()..apply(
        data: {
          'page': {'title': null, 'description': null},
        },
      ),
      dom.div(id: 'content', attributes: {'tabindex': '-1'}, [child]),
    ),
  ]);
}
