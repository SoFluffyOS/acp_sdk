import 'package:acp_sdk_docs/landing/generated_tracks.g.dart';
import 'package:acp_sdk_docs/landing/site_head.dart';
import 'package:acp_sdk_docs/landing/site_links.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

/// Static landing page at `/`, styled in the official Agent Client Protocol
/// editorial aesthetic (`Lora` headings, `Public Sans` body, `#F8F8F6`/`#12141A`
/// surfaces, `#0084D1`/`#00BCFF` primary accent, hairline borders).
class LandingPage extends StatelessComponent {
  const LandingPage({super.key});

  static const _title = 'acp_sdk — Agent Client Protocol SDK for Dart';
  static const _description =
      'Zero-dependency, auto-generated Dart 3 SDK for the Agent Client Protocol '
      '(ACP). Automatically tracks all official v1 and v2 schema releases with '
      'fault-tolerant parsing and bounded-memory JSON-RPC 2.0 transports.';

  @override
  Component build(BuildContext context) {
    final totalDefs = syncedTracks.fold<int>(
      0,
      (sum, t) => sum + t.definitionCount,
    );
    final stableTracks = syncedTracks
        .where((t) => t.channel == 'stable')
        .toList();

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
          _buildHero(stableTracks),
          _buildArchitectureDiagram(),
          _buildTracksSection(totalDefs),
          _buildFeaturesSection(),
          _buildCodeShowcase(),
          _buildPipelineSection(),
        ]),
        _buildFooter(),
      ]),
    );
  }

  Component _buildTopbar() => header(classes: 'topbar', [
    div(classes: 'wrap topbar-inner', [
      a(classes: 'brand', href: '/', [
        img(src: SiteLinks.logo, alt: 'acp_sdk logo', width: 24, height: 24),
        span(classes: 'brand-name', [const Component.text('acp_sdk')]),
        span(classes: 'brand-sub', [const Component.text('Dart')]),
      ]),
      nav(classes: 'nav-links', [
        const a(href: SiteLinks.docs, [Component.text('Documentation')]),
        const a(href: SiteLinks.reference, [
          Component.text('Schema Reference'),
        ]),
        const a(href: '#tracks', [Component.text('Tracks')]),
        const a(href: SiteLinks.acpSite, [Component.text('ACP Spec ↗')]),
        const a(href: SiteLinks.repo, classes: 'nav-github', [
          Component.text('GitHub'),
        ]),
      ]),
    ]),
  ]);

  Component _buildHero(List<TrackSummary> stableTracks) => section(
    classes: 'hero',
    [
      div(classes: 'wrap hero-inner', [
        div(classes: 'eyebrow-row', [
          for (final track in stableTracks)
            a(href: track.docsHref, classes: 'version-pill', [
              span(classes: 'status-dot', []),
              Component.text('${track.id} · ${track.tag}'),
            ]),
        ]),
        h1([
          const Component.text('The Dart 3 SDK for the '),
          span(classes: 'serif-accent', [
            const Component.text('Agent Client Protocol'),
          ]),
        ]),
        const p(classes: 'lead', [
          Component.text(
            'Auto-generated directly from official ACP JSON Schema releases '
            'across every v1 and v2 track. Zero runtime dependencies, '
            'forward-compatible parsing, and zero-copy streaming performance.',
          ),
        ]),
        div(classes: 'hero-actions', [
          const a(classes: 'btn btn-primary', href: SiteLinks.quickstart, [
            Component.text('Get started'),
          ]),
          const a(classes: 'btn btn-ghost', href: SiteLinks.reference, [
            Component.text('Explore Schema Reference'),
          ]),
        ]),
        div(classes: 'install-bar', [
          span(classes: 'prompt-sign', [const Component.text(r'$')]),
          code([const Component.text('dart pub add acp_sdk')]),
        ]),
      ]),
    ],
  );

  Component _buildArchitectureDiagram() => section(classes: 'diagram-band', [
    div(classes: 'wrap', [
      div(classes: 'diagram-card', [
        div(classes: 'diagram-node', [
          span(classes: 'node-kicker', [const Component.text('EDITOR / IDE')]),
          strong([const Component.text('ACP Client')]),
          span(classes: 'node-sub', [
            const Component.text('AcpAgentClient · AcpClientHandler'),
          ]),
        ]),
        div(classes: 'diagram-bridge', [
          span(classes: 'bridge-pill', [
            const Component.text('JSON-RPC 2.0 · NDJSON / Memory'),
          ]),
          div(classes: 'bridge-line', []),
          span(classes: 'bridge-meta', [
            const Component.text(
              'Zero-copy decode · Bounded maxLineBytes · \$/cancel_request',
            ),
          ]),
        ]),
        div(classes: 'diagram-node', [
          span(classes: 'node-kicker', [const Component.text('CODING AGENT')]),
          strong([const Component.text('ACP Agent')]),
          span(classes: 'node-sub', [
            const Component.text('AcpAgentHandler · AcpClientPeer'),
          ]),
        ]),
      ]),
    ]),
  ]);

  Component _buildTracksSection(
    int totalDefs,
  ) => section(id: 'tracks', classes: 'section', [
    div(classes: 'wrap', [
      div(classes: 'section-head', [
        span(classes: 'kicker', [const Component.text('SCHEMA TRACKS')]),
        h2([
          const Component.text(
            'Every upstream track, synchronized automatically',
          ),
        ]),
        p([
          Component.text(
            'Tracking ${syncedTracks.length} official channels ($totalDefs generated '
            'definitions) from $upstreamRepository. Each track compiles as an '
            'isolated library so unused versions tree-shake to zero bytes.',
          ),
        ]),
      ]),
      div(classes: 'tracks-grid', [
        for (final t in syncedTracks)
          a(href: t.docsHref, classes: 'panel track-card', [
            div(classes: 'track-head', [
              strong([Component.text(t.label)]),
              span(
                classes:
                    'chip ${t.channel == 'stable' ? 'chip-stable' : 'chip-unstable'}',
                [Component.text(t.channel)],
              ),
            ]),
            div(classes: 'track-tag', [Component.text(t.tag)]),
            pre(classes: 'track-import', [
              code([Component.text("import '${t.importUri}';")]),
            ]),
            div(classes: 'track-meta', [
              span([Component.text('Protocol v${t.protocolVersion}')]),
              span(classes: 'sep', [const Component.text('·')]),
              span([Component.text('${t.definitionCount} defs')]),
              span(classes: 'sep', [const Component.text('·')]),
              span([Component.text('${t.methodCount} methods')]),
            ]),
          ]),
      ]),
    ]),
  ]);

  Component _buildFeaturesSection() =>
      section(id: 'features', classes: 'section section-alt', [
        div(classes: 'wrap', [
          div(classes: 'section-head', [
            span(classes: 'kicker', [
              const Component.text('ENGINEERING GUARANTEES'),
            ]),
            h2([
              const Component.text('Designed to stay resilient as ACP evolves'),
            ]),
            const p([
              Component.text(
                'Built around real-world ACP client and agent feedback — no '
                'unexpected cast crashes, no build_runner overhead, and no '
                'unbounded stream buffers.',
              ),
            ]),
          ]),
          div(classes: 'features-grid', [
            for (final item in _features)
              article(classes: 'panel feature-card', [
                span(classes: 'feature-tag', [Component.text(item.tag)]),
                h3([Component.text(item.title)]),
                p([Component.text(item.body)]),
              ]),
          ]),
        ]),
      ]);

  Component _buildCodeShowcase() => section(classes: 'section', [
    div(classes: 'wrap code-split', [
      div(classes: 'code-copy', [
        span(classes: 'kicker', [const Component.text('DART 3 ERGONOMICS')]),
        h2([
          const Component.text(
            'Exhaustive pattern matching with lossless fallbacks',
          ),
        ]),
        const p([
          Component.text(
            'Every ACP tagged union compiles to a Dart 3 sealed class with an '
            'Unknown variant. Open extension-type enums and preserved extra '
            'maps guarantee forward compatibility with newer agents.',
          ),
        ]),
        div(classes: 'code-links', [
          const a(classes: 'text-link', href: '/docs/guides/safe-parsing', [
            Component.text('Read Safe Parsing & Performance →'),
          ]),
          const a(classes: 'text-link', href: '/docs/guides/transports', [
            Component.text('Read Transports & Cancellation →'),
          ]),
        ]),
      ]),
      div(classes: 'code-window', [
        div(classes: 'code-chrome', [
          span(classes: 'code-tab', [
            const Component.text('session_handler.dart'),
          ]),
          span(classes: 'code-lang', [const Component.text('Dart 3')]),
        ]),
        pre(classes: 'code-pre', [
          code([
            const Component.text('''import 'package:acp_sdk/v1.dart';

void handleUpdate(SessionUpdate update) {
  switch (update) {
    case SessionUpdateAgentMessageChunk(:final value):
      if (value.content case ContentBlockText(:final value)) {
        stdout.write(value.text);
      }
    case SessionUpdateToolCallUpdate(:final value):
      // Invalid array items skipped via x-deserialize-skip-invalid-items
      print('[\${value.toolCallId}] \${value.status?.value}');
    case SessionUpdateUnknown(:final discriminator, :final rawJson):
      // Forward-compatible: never crashes on newer protocol versions
      print('Unrecognized update \$discriminator: \$rawJson');
    default:
      break;
  }
}'''),
          ]),
        ]),
      ]),
    ]),
  ]);

  Component _buildPipelineSection() => section(classes: 'section section-alt', [
    div(classes: 'wrap', [
      div(classes: 'section-head', [
        span(classes: 'kicker', [const Component.text('CONTINUOUS SYNC')]),
        h2([
          const Component.text(
            'Automated from upstream release to docs deploy',
          ),
        ]),
        const p([
          Component.text(
            'GitHub Actions polls upstream releases every 6 hours, regenerates '
            'both Dart code and Markdown schema references, validates strict '
            'analysis and tests, and opens a pull request automatically.',
          ),
        ]),
      ]),
      div(classes: 'pipeline-grid', [
        for (final step in _pipelineSteps)
          div(classes: 'panel step-card', [
            span(classes: 'step-index', [Component.text(step.index)]),
            h3([Component.text(step.title)]),
            p([Component.text(step.detail)]),
          ]),
      ]),
    ]),
  ]);

  Component _buildFooter() => footer(classes: 'footer', [
    div(classes: 'wrap footer-inner', [
      div(classes: 'footer-brand', [
        strong([const Component.text('acp_sdk')]),
        const span([
          Component.text(
            ' · Auto-generated Dart 3 SDK for the Agent Client Protocol',
          ),
        ]),
      ]),
      div(classes: 'footer-links', [
        const a(href: SiteLinks.docs, [Component.text('Docs')]),
        const a(href: SiteLinks.reference, [Component.text('Reference')]),
        const a(href: SiteLinks.llmsTxt, [Component.text('llms.txt')]),
        const a(href: SiteLinks.repo, [Component.text('GitHub')]),
        const a(href: SiteLinks.acpSite, [
          Component.text('agentclientprotocol.com'),
        ]),
      ]),
    ]),
  ]);
}

const _features = <({String tag, String title, String body})>[
  (
    tag: 'RUNTIME',
    title: 'Zero Runtime Dependencies',
    body:
        'Pure Dart SDK core with no build_runner, json_annotation, or freezed. '
        'runtime.dart stays free of dart:io so it runs on VM, Flutter, Web, and WASM.',
  ),
  (
    tag: 'SCHEMA HINTS',
    title: 'Full x-deserialize-* Support',
    body:
        'Generated decoders honor x-deserialize-default-on-error, '
        'x-deserialize-default-on-null, and x-deserialize-skip-invalid-items '
        'plus safe int/double JSON coercion.',
  ),
  (
    tag: 'PERFORMANCE',
    title: 'Zero-Copy Streaming Fast Path',
    body:
        'Zero-copy expectMap on jsonDecode output, zero-copy _fromMap union '
        'delegation, canonical tear-offs instead of per-field closures, and '
        'allocation-free Object.hash.',
  ),
  (
    tag: 'MEMORY SAFETY',
    title: 'Bounded NDJSON Framing',
    body:
        'Single-pass byte framing handles split UTF-8 chunks, enforces '
        'maxLineBytes to prevent OOM, and routes stray CLI stdout banners to '
        'onProtocolNoise without dropping sessions.',
  ),
  (
    tag: 'EVOLUTION',
    title: 'Non-Breaking Handler Mixins',
    body:
        'Generated AcpAgentHandler and AcpClientHandler provide safe defaults '
        '(-32601 Method not found / no-op) so upstream method additions never '
        'break existing subclasses.',
  ),
  (
    tag: 'LIFECYCLE',
    title: 'Leak-Free Cancellation',
    body:
        'AcpCancelToken propagates \$/cancel_request over the wire and detaches '
        'listeners automatically in finally, preventing closure retention on '
        'long-lived session tokens.',
  ),
];

const _pipelineSteps = <({String index, String title, String detail})>[
  (
    index: '01',
    title: 'Discover Releases',
    detail: 'tool/sync_schemas.dart discovers all schema-v* tracks & assets.',
  ),
  (
    index: '02',
    title: 'Generate SDK & Docs',
    detail:
        'tool/generate.dart and tool/generate_docs.dart rebuild all tracks.',
  ),
  (
    index: '03',
    title: 'Verify Determinism',
    detail: '--check, dart format, dart analyze --fatal-infos, and dart test.',
  ),
  (
    index: '04',
    title: 'Open PR & Deploy',
    detail: 'Creates a reviewable PR; merging deploys the Jaspr static site.',
  ),
];
