import 'dart:convert';

/// Lightweight TextMate grammar for non-Dart code blocks so Jaspr's built-in
/// highlighter renders shell, YAML, JSON, and plain text cleanly without
/// throwing on unknown languages.
final String plainGrammar = jsonEncode({
  'name': 'Plain',
  'scopeName': 'source.plain',
  'patterns': [
    {'name': 'comment.line', 'match': r'(^|\s)(#|//).*$'},
    {'name': 'string.quoted.double', 'match': r'"(?:[^"\\]|\\.)*"'},
    {'name': 'string.quoted.single', 'match': r"'(?:[^'\\]|\\.)*'"},
  ],
});

const plainLanguages = <String>[
  'text',
  'sh',
  'bash',
  'shell',
  'zsh',
  'console',
  'json',
  'yaml',
  'yml',
  'toml',
  'markdown',
  'md',
];
