import 'package:acp_sdk/runtime.dart';
import 'package:test/test.dart';

void main() {
  group('AcpJson primitives & numeric coercion', () {
    test(
      'expectInt accepts int and exact whole doubles, rejects fractions/NaN',
      () {
        expect(AcpJson.expectInt(42), 42);
        expect(AcpJson.expectInt(-32602), -32602);
        expect(AcpJson.expectInt(42.0), 42);
        expect(AcpJson.expectInt(-0.0), 0);

        expect(
          () => AcpJson.expectInt(42.5),
          throwsA(isA<AcpFormatException>()),
        );
        expect(
          () => AcpJson.expectInt(double.nan),
          throwsA(isA<AcpFormatException>()),
        );
        expect(
          () => AcpJson.expectInt(double.infinity),
          throwsA(isA<AcpFormatException>()),
        );
        expect(
          () => AcpJson.expectInt('42'),
          throwsA(isA<AcpFormatException>()),
        );
      },
    );

    test('expectDouble widens int to double and rejects non-finite values', () {
      expect(AcpJson.expectDouble(1), 1.0);
      expect(AcpJson.expectDouble(3.14), 3.14);
      expect(
        () => AcpJson.expectDouble(double.nan),
        throwsA(isA<AcpFormatException>()),
      );
      expect(
        () => AcpJson.expectDouble(double.negativeInfinity),
        throwsA(isA<AcpFormatException>()),
      );
      expect(
        () => AcpJson.expectDouble('1.5'),
        throwsA(isA<AcpFormatException>()),
      );
    });

    test('expectMap normalizes untyped Map<dynamic, dynamic>', () {
      final raw = <dynamic, dynamic>{'a': 1, 'b': 'two'};
      final normalized = AcpJson.expectMap(raw);
      expect(normalized, <String, Object?>{'a': 1, 'b': 'two'});

      expect(
        () => AcpJson.expectMap(<dynamic, dynamic>{1: 'bad'}),
        throwsA(isA<AcpFormatException>()),
      );
      expect(
        () => AcpJson.expectMap('not-a-map'),
        throwsA(isA<AcpFormatException>()),
      );
    });

    test('expectList supports skipInvalidItems', () {
      final raw = <Object?>[1, 'bad', 2.0, null, 3];
      expect(
        () => AcpJson.expectList<int>(raw, AcpJson.expectInt),
        throwsA(isA<AcpFormatException>()),
      );
      final tolerant = AcpJson.expectList<int>(
        raw,
        AcpJson.expectInt,
        skipInvalidItems: true,
      );
      expect(tolerant, <int>[1, 2, 3]);
    });

    test('readRequired / readOptional / readWithDefault honor hints', () {
      final map = <String, Object?>{
        'nullList': null,
        'badInt': 'oops',
        'goodInt': 7,
      };

      expect(
        AcpJson.readRequired<List<String>>(
          map,
          'nullList',
          (v, p) =>
              AcpJson.expectList<String>(v, AcpJson.expectString, path: p),
          defaultOnNull: true,
          defaultValue: () => const <String>[],
        ),
        isEmpty,
      );

      expect(
        AcpJson.readOptional<int>(
          map,
          'badInt',
          AcpJson.expectInt,
          defaultOnError: true,
        ),
        isNull,
      );

      expect(
        AcpJson.readWithDefault<int>(
          map,
          'badInt',
          AcpJson.expectInt,
          () => 99,
          defaultOnError: true,
        ),
        99,
      );

      expect(
        () => AcpJson.readRequired<int>(map, 'missing', AcpJson.expectInt),
        throwsA(
          isA<AcpFormatException>().having((e) => e.path, 'path', r'$.missing'),
        ),
      );
    });

    test('deepEquals and deepHash handle nested structures', () {
      final a = <String, Object?>{
        'list': <Object?>[
          1,
          <String, Object?>{'x': true, 'y': 'hi'},
        ],
        'empty': <Object?>[],
      };
      final b = <String, Object?>{
        'empty': <Object?>[],
        'list': <Object?>[
          1,
          <String, Object?>{'y': 'hi', 'x': true},
        ],
      };
      expect(AcpJson.deepEquals(a, b), isTrue);
      expect(AcpJson.deepHash(a), AcpJson.deepHash(b));
      expect(
        AcpJson.deepEquals(a, <String, Object?>{'list': <Object?>[]}),
        isFalse,
      );
    });
  });
}
