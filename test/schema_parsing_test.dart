import 'package:acp_sdk/v1.dart' as v1;
import 'package:acp_sdk/v1_unstable.dart' as v1u;
import 'package:acp_sdk/v2.dart' as v2;
import 'package:acp_sdk/v2_unstable.dart' as v2u;
import 'package:test/test.dart';

void main() {
  group('v1 stable schema parsing & fault tolerance', () {
    test('InitializeRequest defaults & round-trip', () {
      final decoded = v1.InitializeRequest.fromJson(<String, Object?>{
        'protocolVersion': 1,
      });
      expect(decoded.protocolVersion, 1);
      expect(decoded.clientCapabilities.terminal, isFalse);
      expect(decoded.clientCapabilities.fs.readTextFile, isFalse);
      expect(decoded.clientCapabilities.fs.writeTextFile, isFalse);

      final roundTripped = v1.InitializeRequest.fromJson(decoded.toJson());
      expect(roundTripped, decoded);
    });

    test(
      'ContentBlock tagged union round-trips cleanly without leaking tag to extra',
      () {
        const original = v1.ContentBlockText(v1.TextContent(text: 'Hello ACP'));
        final wire = original.toJson();
        expect(wire, <String, Object?>{'type': 'text', 'text': 'Hello ACP'});

        final decoded = v1.ContentBlock.fromJson(wire);
        expect(decoded, isA<v1.ContentBlockText>());
        expect(decoded, original);
        expect((decoded as v1.ContentBlockText).value.extra, isEmpty);
      },
    );

    test(
      'Unknown tagged union variants never crash and round-trip losslessly',
      () {
        final futureBlockJson = <String, Object?>{
          'type': 'future_hologram_v9',
          'resolution': '8k',
          'frames': <int>[1, 2, 3],
        };
        final decoded = v1.ContentBlock.fromJson(futureBlockJson);
        expect(decoded, isA<v1.ContentBlockUnknown>());
        final unknown = decoded as v1.ContentBlockUnknown;
        expect(unknown.discriminator, 'future_hologram_v9');
        expect(unknown.toJson(), futureBlockJson);
      },
    );

    test(
      'Open & closed string enums accept future values without crashing',
      () {
        expect(v1.ToolKind.fromJson('read'), v1.ToolKind.read);
        expect(v1.ToolKind.read.isKnown, isTrue);

        final futureKind = v1.ToolKind.fromJson('_custom_vendor_tool');
        expect(futureKind.value, '_custom_vendor_tool');
        expect(futureKind.isKnown, isFalse);
        expect(futureKind.toJson(), '_custom_vendor_tool');
      },
    );

    test(
      'ErrorCode int enum accepts known codes, custom codes, and whole doubles',
      () {
        expect(v1.ErrorCode.fromJson(-32601), v1.ErrorCode.methodNotFound);
        expect(v1.ErrorCode.fromJson(-32601.0), v1.ErrorCode.methodNotFound);
        final custom = v1.ErrorCode.fromJson(-32099);
        expect(custom.value, -32099);
        expect(custom.isKnown, isFalse);
      },
    );

    test(
      'x-deserialize-skip-invalid-items & x-deserialize-default-on-error on ToolCallUpdate',
      () {
        final decoded = v1.ToolCallUpdate.fromJson(<String, Object?>{
          'toolCallId': 'call_1',
          // Malformed _meta (string instead of object) -> default-on-error yields null
          '_meta': 'not-an-object',
          // Malformed status (int instead of string) -> default-on-error yields null
          'status': 12345,
          // Array with one valid Content item and one completely broken item (int)
          'content': <Object?>[
            <String, Object?>{
              'type': 'content',
              'content': <String, Object?>{
                'type': 'text',
                'text': 'valid output',
              },
            },
            42, // invalid item -> skipped per x-deserialize-skip-invalid-items
          ],
        });

        expect(decoded.toolCallId, 'call_1');
        expect(decoded.meta, isNull);
        expect(decoded.status, isNull);
        expect(decoded.content, hasLength(1));
        expect(decoded.content!.first, isA<v1.ToolCallContentContent>());
      },
    );

    test(
      'x-deserialize-default-on-null handles explicit null arrays safely',
      () {
        final req = v1.NewSessionRequest.fromJson(<String, Object?>{
          'cwd': '/workspace',
          'mcpServers': null,
        });
        expect(req.cwd, '/workspace');
        expect(req.mcpServers, isEmpty);
      },
    );

    test(
      'Hybrid base-properties + tagged union (SessionConfigOption) round-trips cleanly',
      () {
        final opt = v1.SessionConfigOption.fromJson(<String, Object?>{
          'id': 'mode',
          'name': 'Mode',
          'category': 'mode',
          'type': 'boolean',
          'currentValue': true,
        });
        expect(opt, isA<v1.SessionConfigOptionBoolean>());
        expect(opt.id, 'mode');
        expect(opt.category, v1.SessionConfigOptionCategory.mode);
        final roundTripped = v1.SessionConfigOption.fromJson(opt.toJson());
        expect(roundTripped, opt);
      },
    );

    test(
      'SessionUpdate handles multiple tags sharing ContentChunk + unknown tag',
      () {
        final userChunk = v1.SessionUpdate.fromJson(<String, Object?>{
          'sessionUpdate': 'user_message_chunk',
          'content': <String, Object?>{'type': 'text', 'text': 'hi'},
        });
        final agentChunk = v1.SessionUpdate.fromJson(<String, Object?>{
          'sessionUpdate': 'agent_message_chunk',
          'content': <String, Object?>{'type': 'text', 'text': 'hello'},
        });
        final futureUpdate = v1.SessionUpdate.fromJson(<String, Object?>{
          'sessionUpdate': 'telemetry_v99',
          'latencyMs': 12,
        });

        expect(userChunk, isA<v1.SessionUpdateUserMessageChunk>());
        expect(agentChunk, isA<v1.SessionUpdateAgentMessageChunk>());
        expect(futureUpdate, isA<v1.SessionUpdateUnknown>());
        expect(v1.SessionUpdate.fromJson(userChunk.toJson()), userChunk);
        expect(v1.SessionUpdate.fromJson(agentChunk.toJson()), agentChunk);
        expect(futureUpdate.toJson()['latencyMs'], 12);
      },
    );

    test(
      'Extra unknown properties are preserved and copyWith clears nullables',
      () {
        final parsed = v1.TextContent.fromJson(<String, Object?>{
          'text': 'hello',
          '_meta': <String, Object?>{'traceId': 'abc'},
          'vendorFutureField': 99,
        });
        expect(parsed.extra, <String, Object?>{'vendorFutureField': 99});
        expect(parsed.toJson()['vendorFutureField'], 99);

        final cleared = parsed.copyWith(meta: null);
        expect(cleared.meta, isNull);
        expect(cleared.text, 'hello');
        expect(cleared.extra, <String, Object?>{'vendorFutureField': 99});
      },
    );

    test(
      'RequestId untagged primitive union handles null, int, double, string',
      () {
        expect(v1.RequestId.fromJson(null), const v1.RequestIdNull());
        expect(v1.RequestId.fromJson(7), const v1.RequestIdInt(7));
        expect(v1.RequestId.fromJson(7.0), const v1.RequestIdInt(7));
        expect(
          v1.RequestId.fromJson('req-1'),
          const v1.RequestIdString('req-1'),
        );
      },
    );
  });

  group('All schema tracks compile & interoperate independently', () {
    test('v1_unstable includes proxy and unstable tracks', () {
      expect(v1u.AcpTrackInfo.trackId, 'v1_unstable');
      expect(v1u.AcpProxyMethods.proxyInitialize, 'proxy/initialize');

      final mcpRes = v1u.MessageMcpResponse.fromJson(<String, Object?>{
        'result': null,
      });
      expect(mcpRes, isA<v1u.MessageMcpResponseResult>());
      expect((mcpRes as v1u.MessageMcpResponseResult).result, isNull);
    });

    test(
      'v2 stable supports v2 protocol version and open forward-compat unions',
      () {
        expect(v2.AcpTrackInfo.protocolVersion, 2);
        expect(v2.AcpAgentMethods.authLogin, 'auth/login');
        expect(v2.AcpAgentMethods.toolCallCancel, 'tool_call/cancel');

        final req = v2.InitializeRequest.fromJson(<String, Object?>{
          'protocolVersion': 2,
          'info': <String, Object?>{'name': 'test-client', 'version': '1.0.0'},
        });
        expect(req.protocolVersion, 2);
        expect(req.info.name, 'test-client');
        expect(v2.InitializeRequest.fromJson(req.toJson()), req);

        final diff = v2.DiffChange.fromJson(<String, Object?>{
          'operation': 'add',
          'path': 'lib/main.dart',
          'fileType': 'text',
        });
        expect(diff, isA<v2.DiffChangeAdd>());
        expect(v2.DiffChange.fromJson(diff.toJson()), diff);
      },
    );

    test('v2_unstable supports v2 unstable & proxy methods', () {
      expect(v2u.AcpTrackInfo.trackId, 'v2_unstable');
      expect(v2u.AcpTrackInfo.protocolVersion, 2);
      expect(v2u.AcpProxyMethods.proxySuccessor, 'proxy/successor');
      expect(v2u.AcpAgentMethods.providersList, 'providers/list');
    });
  });
}
