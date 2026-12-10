import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Lightweight, zero-JS static syntax highlighter for Dart and shell snippets
/// on the landing page.
Component highlightedDart(String source) => code(_tokenizeDart(source));

Component highlightedShell(String source) => code(_tokenizeShell(source));

const _dartKeywords = <String>{
  'abstract',
  'as',
  'async',
  'await',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'default',
  'do',
  'else',
  'enum',
  'export',
  'extends',
  'extension',
  'factory',
  'false',
  'final',
  'finally',
  'for',
  'if',
  'implements',
  'import',
  'in',
  'interface',
  'is',
  'late',
  'mixin',
  'new',
  'null',
  'on',
  'override',
  'required',
  'return',
  'sealed',
  'static',
  'super',
  'switch',
  'this',
  'throw',
  'true',
  'try',
  'typedef',
  'var',
  'void',
  'while',
  'with',
};

final _dartTokenRegex = RegExp(
  r'(//[^\n]*)' // 1: line comment
  r"|('(?:\\.|[^'\\])*')" // 2: single-quoted string
  r'|("(?:\\.|[^"\\])*")' // 3: double-quoted string
  r'|(@[A-Za-z_][A-Za-z0-9_]*)' // 4: annotation
  r'|(\b\d+(?:\.\d+)?\b)' // 5: number
  r'|(\b[A-Za-z_][A-Za-z0-9_]*\b)', // 6: identifier / keyword / type
);

List<Component> _tokenizeDart(String source) {
  final nodes = <Component>[];
  var cursor = 0;

  for (final match in _dartTokenRegex.allMatches(source)) {
    if (match.start > cursor) {
      nodes.add(Component.text(source.substring(cursor, match.start)));
    }

    final text = match.group(0)!;
    if (match.group(1) != null) {
      nodes.add(span(classes: 'tok-cm', [Component.text(text)]));
    } else if (match.group(2) != null || match.group(3) != null) {
      nodes.add(span(classes: 'tok-str', [Component.text(text)]));
    } else if (match.group(4) != null) {
      nodes.add(span(classes: 'tok-ann', [Component.text(text)]));
    } else if (match.group(5) != null) {
      nodes.add(span(classes: 'tok-num', [Component.text(text)]));
    } else {
      final cls = _classifyDartWord(text, source, match.end);
      if (cls != null) {
        nodes.add(span(classes: cls, [Component.text(text)]));
      } else {
        nodes.add(Component.text(text));
      }
    }
    cursor = match.end;
  }

  if (cursor < source.length) {
    nodes.add(Component.text(source.substring(cursor)));
  }
  return nodes;
}

String? _classifyDartWord(String word, String source, int end) {
  if (_dartKeywords.contains(word)) return 'tok-kw';
  // PascalCase identifiers are types/classes.
  if (RegExp(r'^[A-Z][A-Za-z0-9_]*$').hasMatch(word)) return 'tok-type';
  // Function/method call followed by `(`.
  if (end < source.length && source[end] == '(') return 'tok-fn';
  return null;
}

List<Component> _tokenizeShell(String source) {
  final parts = source.split(' ');
  final nodes = <Component>[
    const span(classes: 'tok-cm', [Component.text(r'$ ')]),
  ];
  for (var i = 0; i < parts.length; i++) {
    if (i > 0) nodes.add(const Component.text(' '));
    final part = parts[i];
    if (i == 0) {
      nodes.add(span(classes: 'tok-fn', [Component.text(part)]));
    } else if (part.startsWith('-')) {
      nodes.add(span(classes: 'tok-kw', [Component.text(part)]));
    } else if (i == parts.length - 1) {
      nodes.add(span(classes: 'tok-str', [Component.text(part)]));
    } else {
      nodes.add(Component.text(part));
    }
  }
  return nodes;
}
