import 'package:acp_sdk_docs/landing/generated_tracks.g.dart';
import 'package:acp_sdk_docs/landing/site_head.dart';
import 'package:acp_sdk_docs/landing/site_links.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

/// Static landing page at `/`.
///
/// Quiet, typographic layout styled in the Agent Client Protocol palette
/// (`Lora` headings, `Public Sans` body, `#F8F8F6` / `#12141A` surfaces,
/// `#0084D1` / `#00BCFF` accent) with tonal elevation and no box borders.
class LandingPage extends StatelessComponent {
  const LandingPage({super.key});

  static const _title = 'acp_sdk — Agent Client Protocol for Dart';
  static const _description =
      'A Dart 3 SDK generated directly from the official Agent Client Protocol '
      '(ACP) schemas across v1 and v2, with no runtime dependencies.';

  @override
  Component build(BuildContext context) {
    final totalDefs = syncedTracks.fold<int>(
      0,
      (sum, t) => sum + t.definitionCount,
    );

    return Document(
      title: _title,
      lang: 'en',
      head: siteHead(title: _title, description: _description),
      body: Component.fragment([
        const a(classes: 'skip', href: '#main', [
          Component.text('Skip to content'),
        ]),
        _buildTopbar(),
        main_(id: 'main', [
          _buildHero(),
          _buildTracksSection(totalDefs),
          _buildCodeSection(),
          _buildDetailsSection(),
        ]),
        _buildFooter(),
      ]),
    );
  }

  Component _buildTopbar() => header(id: 'top', classes: 'topbar', [
    div(classes: 'wrap topbar-inner', [
      a(classes: 'brand', href: '/', [
        img(src: SiteLinks.logo, alt: 'acp_sdk', width: 24, height: 24),
        span(classes: 'brand-name', [const Component.text('acp_sdk')]),
      ]),
      nav(classes: 'nav-links', [
        const a(href: SiteLinks.docs, [Component.text('Docs')]),
        const a(href: SiteLinks.reference, [Component.text('Reference')]),
        const a(href: SiteLinks.acpSite, [Component.text('ACP Spec')]),
        const a(href: SiteLinks.repo, [Component.text('GitHub')]),
      ]),
    ]),
  ]);

  Component _buildHero() => section(classes: 'hero', [
    div(classes: 'wrap hero-inner', [
      h1([
        const Component.text('Agent Client Protocol for '),
        span(classes: 'accent', [const Component.text('Dart')]),
      ]),
      const p(classes: 'lead', [
        Component.text(
          'A Dart 3 SDK generated directly from the official ACP schemas — '
          'tracking v1 and v2 automatically, with no runtime dependencies.',
        ),
      ]),
      div(classes: 'hero-actions', [
        const a(classes: 'btn btn-primary', href: SiteLinks.quickstart, [
          Component.text('Get started'),
        ]),
        const a(classes: 'btn btn-subtle', href: SiteLinks.reference, [
          Component.text('Schema reference'),
        ]),
      ]),
      pre(classes: 'install-line', [
        code([const Component.text('dart pub add acp_sdk')]),
      ]),
    ]),
  ]);

  Component _buildTracksSection(
    int totalDefs,
  ) => section(id: 'tracks', classes: 'band', [
    div(classes: 'wrap', [
      div(classes: 'section-head', [
        h2([const Component.text('Schema tracks')]),
        p([
          Component.text(
            'Synced from $upstreamRepository across ${syncedTracks.length} '
            'channels ($totalDefs definitions). Import only the track you use.',
          ),
        ]),
      ]),
      div(classes: 'tracks-grid', [
        for (final t in syncedTracks)
          a(href: t.docsHref, classes: 'track-tile', [
            div(classes: 'track-top', [
              strong([Component.text(t.label)]),
              span(classes: 'track-version', [Component.text(t.tag)]),
            ]),
            code(classes: 'track-import', [
              Component.text("import '${t.importUri}';"),
            ]),
            span(classes: 'track-meta', [
              Component.text(
                'Protocol v${t.protocolVersion} · '
                '${t.definitionCount} defs · '
                '${t.methodCount} methods',
              ),
            ]),
          ]),
      ]),
    ]),
  ]);

  Component _buildCodeSection() => section(classes: 'section', [
    div(classes: 'wrap code-split', [
      div(classes: 'code-copy', [
        h2([const Component.text('Typed models that accept unknown values')]),
        const p([
          Component.text(
            'Discriminated unions compile to Dart 3 sealed classes with an '
            'Unknown fallback. Unrecognized enum strings and extra JSON keys '
            'round-trip intact instead of throwing.',
          ),
        ]),
        div(classes: 'text-links', [
          const a(href: '/docs/guides/safe-parsing', [
            Component.text('Safe parsing →'),
          ]),
          const a(href: '/docs/guides/transports', [
            Component.text('Transports & cancellation →'),
          ]),
        ]),
      ]),
      pre(classes: 'code-block', [
        code([
          const Component.text('''import 'package:acp_sdk/v1.dart';

void handleUpdate(SessionUpdate update) {
  switch (update) {
    case SessionUpdateAgentMessageChunk(:final value):
      if (value.content case ContentBlockText(:final value)) {
        stdout.write(value.text);
      }
    case SessionUpdateToolCallUpdate(:final value):
      print('\${value.toolCallId}: \${value.status?.value}');
    case SessionUpdateUnknown(:final discriminator, :final rawJson):
      print('Unknown update \$discriminator: \$rawJson');
    default:
      break;
  }
}'''),
        ]),
      ]),
    ]),
  ]);

  Component _buildDetailsSection() => section(classes: 'band', [
    div(classes: 'wrap', [
      div(classes: 'section-head', [
        h2([const Component.text('How it is built')]),
      ]),
      div(classes: 'details-grid', [
        for (final item in _details)
          div(classes: 'detail-item', [
            h3([Component.text(item.title)]),
            p([Component.text(item.body)]),
          ]),
      ]),
    ]),
  ]);

  Component _buildFooter() => footer(classes: 'footer', [
    div(classes: 'wrap footer-grid', [
      div(classes: 'footer-brand', [
        strong([const Component.text('acp_sdk')]),
        const p([Component.text('Agent Client Protocol SDK for Dart.')]),
      ]),
      _footerCol('Documentation', const [
        ('Overview', SiteLinks.docs),
        ('Quick start', SiteLinks.quickstart),
        ('Schema reference', SiteLinks.reference),
        ('llms.txt', SiteLinks.llmsTxt),
      ]),
      _footerCol('Open source', const [
        ('acp_sdk on GitHub', SiteLinks.repo),
        ('SoFluffyOS GitHub', SiteLinks.sofluffyGithub),
        ('ACP Specification', SiteLinks.acpSite),
        ('Upstream schemas', SiteLinks.upstream),
      ]),
      _footerCol('SoFluffy', const [
        ('sofluffy.io', SiteLinks.sofluffy),
        ('agentclientprotocol.sofluffy.io', SiteLinks.origin),
      ]),
    ]),
    div(classes: 'wrap footer-bottom', [
      p([
        const Component.text('Part of '),
        const a(href: SiteLinks.sofluffy, [Component.text('sofluffy.io')]),
        const Component.text(' · '),
        const a(href: SiteLinks.sofluffyGithub, [Component.text('SoFluffyOS')]),
      ]),
      const a(href: '#top', [Component.text('Back to top ↑')]),
    ]),
  ]);

  Component _footerCol(String title, List<(String, String)> links) => nav(
    classes: 'footer-col',
    attributes: {'aria-label': title},
    [
      h3([Component.text(title)]),
      ul([
        for (final (label, href) in links)
          li([
            a(href: href, [Component.text(label)]),
          ]),
      ]),
    ],
  );
}

const _details = <({String title, String body})>[
  (
    title: 'No runtime dependencies',
    body:
        'Pure Dart SDK. runtime.dart avoids dart:io so the core works on '
        'VM, Flutter, Web, and WASM without build_runner or package conflicts.',
  ),
  (
    title: 'Follows every schema track',
    body:
        'GitHub Actions syncs every official schema-v* release into isolated '
        'libraries for v1, v1 unstable, v2, and v2 unstable.',
  ),
  (
    title: 'Respects ACP schema hints',
    body:
        'Generated parsers implement x-deserialize-default-on-error, '
        'x-deserialize-default-on-null, and x-deserialize-skip-invalid-items.',
  ),
  (
    title: 'Bounded stdio framing',
    body:
        'Single-pass NDJSON framing handles split UTF-8 chunks, caps single '
        'line size, and passes stray stdout output to onProtocolNoise.',
  ),
  (
    title: 'Non-breaking handlers',
    body:
        'AcpAgentHandler and AcpClientHandler provide default implementations '
        'so newly added upstream methods do not break existing subclasses.',
  ),
  (
    title: 'Low allocation overhead',
    body:
        'Uses direct function tear-offs, zero-copy map decoding, Object.hash, '
        'and automatic cancel-listener cleanup when requests finish.',
  ),
];
