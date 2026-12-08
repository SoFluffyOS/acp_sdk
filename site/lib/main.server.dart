/// `acp_sdk` static site: landing page at `/`, and `../docs` pre-rendered
/// under `/docs/...` using Jaspr + `jaspr_content`.
library;

import 'package:acp_sdk_docs/content/docs_loader.dart';
import 'package:acp_sdk_docs/content/plain_grammar.dart';
import 'package:acp_sdk_docs/extensions/markdown_links_extension.dart';
import 'package:acp_sdk_docs/extensions/page_meta_extension.dart';
import 'package:acp_sdk_docs/landing/landing.dart';
import 'package:acp_sdk_docs/layouts/acp_docs_layout.dart';
import 'package:acp_sdk_docs/main.server.options.dart';
import 'package:acp_sdk_docs/navigation/docs_sidebar.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:jaspr_content/components/callout.dart';
import 'package:jaspr_content/components/code_block.dart';
import 'package:jaspr_content/components/header.dart';
import 'package:jaspr_content/components/theme_toggle.dart';
import 'package:jaspr_content/jaspr_content.dart';
import 'package:jaspr_content/theme.dart';
import 'package:jaspr_router/jaspr_router.dart';

/// Markdown docs live at the package root (`../docs`) without duplication.
const docsRoot = '../docs';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(
    ContentApp.custom(
      loaders: [DocsLoader(docsRoot)],
      configResolver: PageConfig.all(
        parsers: const [MarkdownParser()],
        extensions: [
          const MarkdownLinksExtension(),
          const PageMetaExtension(),
          HeadingAnchorsExtension(),
          const TableOfContentsExtension(),
        ],
        components: [
          Callout(),
          CodeBlock(
            defaultLanguage: 'text',
            grammars: {
              for (final language in plainLanguages) language: plainGrammar,
            },
          ),
        ],
        layouts: [
          AcpDocsLayout(
            header: const Header(
              title: 'acp_sdk',
              logo: SiteLinks.logo,
              items: [
                a(classes: 'docs-nav-link', href: '/', [
                  Component.text('Home'),
                ]),
                a(classes: 'docs-nav-link', href: SiteLinks.docs, [
                  Component.text('Docs'),
                ]),
                a(classes: 'docs-nav-link', href: SiteLinks.reference, [
                  Component.text('Reference'),
                ]),
                a(classes: 'docs-nav-link', href: SiteLinks.repo, [
                  Component.text('GitHub'),
                ]),
                ThemeToggle(),
              ],
            ),
            sidebar: docsSidebar(docsRoot),
          ),
        ],
        theme: ContentTheme(
          primary: const ThemeColor(Color('#0084D1'), dark: Color('#00BCFF')),
          background: const ThemeColor(
            Color('#F8F8F6'),
            dark: Color('#12141A'),
          ),
          colors: [ContentColors.quoteBorders.apply(const Color('#0084D1'))],
        ),
      ),
      routerBuilder: (routes) => Router(
        routes: [
          Route(path: '/', builder: (_, _) => const LandingPage()),
          Route(path: '/404.html', builder: (_, _) => const NotFoundPage()),
          for (final loaderRoutes in routes) ...loaderRoutes,
        ],
      ),
    ),
  );
}
