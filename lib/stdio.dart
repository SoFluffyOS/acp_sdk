/// `dart:io` convenience helpers for connecting ACP over `stdin`/`stdout` or
/// a spawned [Process].
library;

import 'dart:io';

import 'runtime.dart';

/// Creates an [NdjsonTransport] bound to the current process's [stdin] and
/// [stdout] (for implementing an ACP agent subprocess).
NdjsonTransport createStdioTransport({ProtocolNoiseHandler? onProtocolNoise}) =>
    NdjsonTransport(
      input: stdin,
      output: stdout,
      onProtocolNoise: onProtocolNoise,
      closeOutputOnClose: false,
    );

/// Creates an [NdjsonTransport] bound to a spawned agent [process]'s `stdout`
/// (incoming) and `stdin` (outgoing).
NdjsonTransport createProcessTransport(
  Process process, {
  ProtocolNoiseHandler? onProtocolNoise,
}) => NdjsonTransport(
  input: process.stdout,
  output: process.stdin,
  onProtocolNoise: onProtocolNoise,
);
