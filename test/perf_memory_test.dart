import 'dart:async';
import 'dart:convert';

import 'package:acp_sdk/v1.dart' as v1;
import 'package:test/test.dart';

void main() {
  group('Performance & memory safety guarantees', () {
    test('AcpJson.expectMap is zero-copy on jsonDecode output', () {
      final decoded = jsonDecode('{"type":"text","text":"hello"}');
      final mapped = v1.AcpJson.expectMap(decoded);
      expect(identical(decoded, mapped), isTrue);
    });

    test('high-throughput streaming parse/serialize (10,000 chunks)', () {
      final sampleJson = jsonDecode(
        jsonEncode(<String, Object?>{
          'sessionId': 'sess-bench',
          'update': <String, Object?>{
            'sessionUpdate': 'agent_message_chunk',
            'content': <String, Object?>{
              'type': 'text',
              'text': 'The quick brown fox jumps over the lazy dog.',
            },
          },
        }),
      );

      // Warm up JIT
      for (var i = 0; i < 200; i++) {
        v1.SessionNotification.fromJson(sampleJson).toJson();
      }

      final sw = Stopwatch()..start();
      var totalLen = 0;
      for (var i = 0; i < 10000; i++) {
        final notif = v1.SessionNotification.fromJson(sampleJson);
        final back = notif.toJson();
        totalLen += (back['sessionId'] as String).length;
      }
      sw.stop();

      expect(totalLen, 10000 * 'sess-bench'.length);
      // Should easily complete in < 250ms even in unoptimized debug VM; allow
      // generous 2s CI ceiling to avoid flakiness while still catching O(n^2).
      expect(sw.elapsedMilliseconds, lessThan(2000));
    });

    test(
      'reusing a long-lived AcpCancelToken across 1,000 requests leaks 0 listeners',
      () async {
        final (clientTransport, agentTransport) = v1.MemoryTransport.createPair(
          cloneViaJson: false,
        );
        final clientConn = v1.AcpConnection(clientTransport);
        final agentConn = v1.AcpConnection(agentTransport);

        agentConn.onRequest('ping', (params, _) => params);

        final sharedToken = v1.AcpCancelToken();
        for (var i = 0; i < 1000; i++) {
          final res = await clientConn.sendRequest<int>(
            'ping',
            i,
            v1.AcpJson.expectInt,
            cancelToken: sharedToken,
          );
          expect(res, i);
        }

        // Every completed request MUST detach its cancel listener immediately.
        expect(sharedToken.listenerCount, 0);

        await clientConn.close();
        await agentConn.close();
      },
    );

    test(
      'NdjsonTransport enforces maxLineBytes without OOM and recovers on next line',
      () async {
        final input = StreamController<List<int>>();
        final output = StreamController<List<int>>();
        final outputDrain = output.stream.drain<void>();
        addTearDown(() async {
          await output.close();
          await outputDrain;
        });

        final noiseErrors = <Object>[];
        final transport = v1.NdjsonTransport(
          input: input.stream,
          output: output.sink,
          maxLineBytes: 256,
          onProtocolNoise: (_, err) => noiseErrors.add(err),
        );

        final received = <Object?>[];
        final done = Completer<void>();
        final sub = transport.incoming.listen(
          received.add,
          onDone: done.complete,
        );

        // 1. Valid line under limit
        input.add(utf8.encode('{"jsonrpc":"2.0","id":1,"result":"ok1"}\n'));
        // 2. Oversized line split across multiple chunks (exceeds 256 bytes)
        for (var i = 0; i < 20; i++) {
          input.add(utf8.encode('x' * 50));
        }
        input.add(utf8.encode('\n'));
        // 3. Valid line after oversized garbage -> must recover seamlessly!
        input.add(
          utf8.encode('{"jsonrpc":"2.0","id":2,"result":"recovered"}\n'),
        );

        await input.close();
        await done.future;

        expect(noiseErrors, hasLength(1));
        expect(noiseErrors.first, isA<v1.AcpTransportException>());
        expect(received, hasLength(2));
        expect((received[0] as Map<String, Object?>)['result'], 'ok1');
        expect((received[1] as Map<String, Object?>)['result'], 'recovered');

        await sub.cancel();
        await transport.close();
      },
    );
  });
}
