import 'package:acp_sdk_docs/landing/site_head.dart';
import 'package:acp_sdk_docs/landing/site_links.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

/// Static 404 page rendered at `/404.html`.
class NotFoundPage extends StatelessComponent {
  const NotFoundPage({super.key});

  @override
  Component build(BuildContext context) => Document(
    title: 'Page not found · acp_sdk',
    lang: 'en',
    head: siteHead(
      title: 'Page not found · acp_sdk',
      description: 'The requested acp_sdk documentation page was not found.',
    ),
    body: main_(classes: 'hero', [
      div(classes: 'wrap hero-inner', [
        h1([const Component.text('404 — Page not found')]),
        const p(classes: 'lead', [
          Component.text(
            'That route does not exist. Try the landing page or the '
            'auto-generated schema reference.',
          ),
        ]),
        div(classes: 'hero-actions', [
          const a(classes: 'btn btn-primary', href: '/', [
            Component.text('Home'),
          ]),
          const a(classes: 'btn btn-subtle', href: SiteLinks.docs, [
            Component.text('Browse Docs'),
          ]),
        ]),
      ]),
    ]),
  );
}
