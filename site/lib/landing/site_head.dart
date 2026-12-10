import 'package:acp_sdk_docs/landing/site_links.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Shared `<head>` tags for hand-built static pages (`/` and `/404.html`).
///
/// Mirrors the official Agent Client Protocol visual language:
/// - Editorial serif headings (`Lora`)
/// - Clean technical body typography (`Public Sans`)
/// - Crisp monospace code (`JetBrains Mono`)
/// - Warm paper light (`#F8F8F6`) and deep obsidian dark (`#12141A`) surfaces
List<Component> siteHead({
  required String title,
  required String description,
  String path = '/',
}) => [
  meta(name: 'description', content: description),
  const meta(name: 'viewport', content: 'width=device-width, initial-scale=1'),
  const meta(name: 'color-scheme', content: 'light dark'),
  const meta(
    name: 'theme-color',
    content: '#F8F8F6',
    attributes: {'media': '(prefers-color-scheme: light)'},
  ),
  const meta(
    name: 'theme-color',
    content: '#12141A',
    attributes: {'media': '(prefers-color-scheme: dark)'},
  ),
  link(rel: 'canonical', href: '${SiteLinks.origin}$path'),
  const link(rel: 'icon', type: 'image/svg+xml', href: SiteLinks.logo),
  const link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
  const link(
    rel: 'preconnect',
    href: 'https://fonts.gstatic.com',
    attributes: {'crossorigin': ''},
  ),
  const link(
    rel: 'stylesheet',
    href:
        'https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;500;600&family=Lora:ital,wght@0,500;0,600;0,700;1,400&family=Public+Sans:wght@400;500;600;700&display=swap',
  ),
  const link(rel: 'stylesheet', href: SiteLinks.stylesheet),
  const meta(attributes: {'property': 'og:type'}, content: 'website'),
  const meta(attributes: {'property': 'og:site_name'}, content: 'acp_sdk'),
  meta(attributes: {'property': 'og:title'}, content: title),
  meta(attributes: {'property': 'og:description'}, content: description),
  meta(attributes: {'property': 'og:url'}, content: '${SiteLinks.origin}$path'),
  const meta(name: 'twitter:card', content: 'summary'),
];
