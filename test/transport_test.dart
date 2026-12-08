import 'dart:async';
import 'dart:convert';

import 'package:acp_sdk/runtime.dart';
import 'package:test/test.dart';

void main() {
  group('NdjsonTransport robustness', () {
    test(
      'handles 1-byte chunks, split UTF-8 characters, blank lines, and stdout noise',
      () async {
        final inputController = StreamController<List<int>>();
        final outputBytes = <int>[];
        final outputController = StreamController<List<int>>();
        addTearDown(outputController.close);
        final outputSub = outputController.stream.listen(outputBytes.addAll);

        final noiseLines = <String>[];
        final transport = NdjsonTransport(
          input: inputController.stream,
          output: outputController.sink,
          onProtocolNoise: (line, _) => noiseLines.add(line),
        );

        final received = <Object?>[];
        final done = Completer<void>();
        final sub = transport.incoming.listen(
          received.add,
          onDone: done.complete,
        );

        // Mix stray startup banner, blank lines, valid JSON with multi-byte UTF-8,
        // another warning line, and a second valid JSON frame.
        final wireText = [
          'Starting ACP agent v1.2.3...',
          '',
          '   ',
          jsonEncode(<String, Object?>{
            'jsonrpc': '2.0',
            'id': 1,
            'result': <String, Object?>{'greeting': 'こんにちは 🚀 ACP'},
          }),
          '[WARN] telemetry disabled',
          jsonEncode(<String, Object?>{
            'jsonrpc': '2.0',
            'method': 'session/update',
            'params': <String, Object?>{'ok': true},
          }),
          '',
        ].join('\n');

        // Feed 1 byte at a time to stress chunk boundaries & multi-byte UTF-8 splitting!
        final allBytes = utf8.encode(wireText);
        for (final byte in allBytes) {
          inputController.add(<int>[byte]);
        }
        await inputController.close();
        await done.future;

        expect(noiseLines, <String>[
          'Starting ACP agent v1.2.3...',
          '[WARN] telemetry disabled',
        ]);
        expect(received, hasLength(2));
        expect((received[0] as Map<String, Object?>)['id'], 1);
        expect(
          ((received[0] as Map<String, Object?>)['result']
              as Map<String, Object?>)['greeting'],
          'こんにちは 🚀 ACP',
        );
        expect(
          (received[1] as Map<String, Object?>)['method'],
          'session/update',
        );

        await transport.close();
        await sub.cancel();
        await outputSub.cancel();
      },
    );

    test(
      'handles large >256KB single-line JSON payloads and serialized writes',
      () async {
        final pipe = StreamController<List<int>>();
        addTearDown(pipe.close);
        final transport = NdjsonTransport(
          input: pipe.stream,
          output: pipe.sink,
        );

        final received = <Object?>[];
        final sub = transport.incoming.listen(received.add);

        final hugeText = 'A' * 300000;
        await Future.wait(<Future<void>>[
          transport.send(<String, Object?>{
            'jsonrpc': '2.0',
            'id': 1,
            'result': hugeText,
          }),
          transport.send(<String, Object?>{
            'jsonrpc': '2.0',
            'id': 2,
            'result': 'second',
          }),
        ]);

        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(received, hasLength(2));
        expect((received[0] as Map<String, Object?>)['result'], hugeText);
        expect((received[1] as Map<String, Object?>)['result'], 'second');

        await sub.cancel();
        await transport.close();
      },
    );
  });
}
