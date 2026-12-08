/// Fault-tolerant, zero-dependency JSON parsing and structural equality helpers.
///
/// Designed specifically around Agent Client Protocol (ACP) forward-compatibility
/// rules and schema deserialization hints:
/// - `x-deserialize-default-on-error`
/// - `x-deserialize-default-on-null`
/// - `x-deserialize-skip-invalid-items`
/// - Safe `int` / `double` numeric coercion
/// - Lossless preservation of unknown extra properties
library;

import 'exceptions.dart';

/// Sentinel used by generated `copyWith` methods so nullable fields can be
/// explicitly set to `null` while omitted arguments preserve their current value.
const Object acpUnset = _AcpUnset();

final class _AcpUnset {
  const _AcpUnset();
}

/// Static utility methods used by generated ACP schema models.
abstract final class AcpJson {
  /// Validates that [value] is a JSON object with string keys and returns a
  /// normalized `Map<String, Object?>`.
  static Map<String, Object?> expectMap(Object? value, [String path = r'$']) {
    if (value is Map<String, Object?>) {
      return value;
    }
    if (value is Map) {
      final result = <String, Object?>{};
      for (final entry in value.entries) {
        final key = entry.key;
        if (key is! String) {
          throw AcpFormatException(
            path: path,
            message: 'Expected String map key, got ${key.runtimeType}',
            actualValue: key,
          );
        }
        result[key] = entry.value;
      }
      return result;
    }
    throw AcpFormatException(
      path: path,
      message: 'Expected JSON object, got ${value.runtimeType}',
      actualValue: value,
    );
  }

  /// Validates that [value] is a [String].
  static String expectString(Object? value, [String path = r'$']) {
    if (value is String) return value;
    throw AcpFormatException(
      path: path,
      message: 'Expected String, got ${value.runtimeType}',
      actualValue: value,
    );
  }

  /// Validates that [value] is a [bool].
  static bool expectBool(Object? value, [String path = r'$']) {
    if (value is bool) return value;
    throw AcpFormatException(
      path: path,
      message: 'Expected bool, got ${value.runtimeType}',
      actualValue: value,
    );
  }

  /// Validates that [value] is an integer.
  ///
  /// Also safely accepts finite whole-number [double]s (e.g. `42.0` from
  /// JavaScript or JSON number serializers) while rejecting fractional or
  /// non-finite numbers (`NaN`, `Infinity`).
  static int expectInt(Object? value, [String path = r'$']) {
    if (value is int) return value;
    if (value is double &&
        value.isFinite &&
        value == value.truncateToDouble()) {
      return value.toInt();
    }
    throw AcpFormatException(
      path: path,
      message: 'Expected integer, got ${value.runtimeType} ($value)',
      actualValue: value,
    );
  }

  /// Validates that [value] is a finite JSON number (`int` or `double`).
  ///
  /// Safely widens `int` values to `double`, avoiding Dart's `int is! double`
  /// runtime cast error on JSON payloads like `{"temperature": 1}`.
  static double expectDouble(Object? value, [String path = r'$']) {
    if (value is num) {
      final d = value.toDouble();
      if (d.isFinite) return d;
    }
    throw AcpFormatException(
      path: path,
      message: 'Expected finite number, got ${value.runtimeType} ($value)',
      actualValue: value,
    );
  }

  /// Fast specialized decoder for `List<String>` avoiding per-item closure overhead.
  static List<String> expectStringList(
    Object? value, [
    String path = r'$',
    bool skipInvalidItems = false,
  ]) {
    if (value is! List) {
      throw AcpFormatException(
        path: path,
        message: 'Expected JSON array, got ${value.runtimeType}',
        actualValue: value,
      );
    }
    if (value.isEmpty) return const <String>[];
    final result = <String>[];
    for (var i = 0; i < value.length; i++) {
      final item = value[i];
      if (item is String) {
        result.add(item);
      } else if (!skipInvalidItems) {
        throw AcpFormatException(
          path: '$path[$i]',
          message: 'Expected String, got ${item.runtimeType}',
          actualValue: item,
        );
      }
    }
    return result;
  }

  /// Validates that [value] is a JSON array and parses each element with
  /// [parseItem].
  ///
  /// When [skipInvalidItems] is `true` (ACP `x-deserialize-skip-invalid-items`),
  /// elements that fail parsing are silently dropped instead of failing the
  /// entire list.
  static List<T> expectList<T>(
    Object? value,
    T Function(Object? item, String itemPath) parseItem, {
    String path = r'$',
    bool skipInvalidItems = false,
  }) {
    if (value is! List) {
      throw AcpFormatException(
        path: path,
        message: 'Expected JSON array, got ${value.runtimeType}',
        actualValue: value,
      );
    }
    final result = <T>[];
    for (var i = 0; i < value.length; i++) {
      final itemPath = '$path[$i]';
      if (skipInvalidItems) {
        try {
          result.add(parseItem(value[i], itemPath));
        } on Object {
          // Intentionally skipped per x-deserialize-skip-invalid-items.
        }
      } else {
        result.add(parseItem(value[i], itemPath));
      }
    }
    return result;
  }

  /// Validates that [value] is a JSON object and parses every entry value with
  /// [parseValue].
  static Map<String, V> expectMapOf<V>(
    Object? value,
    V Function(Object? item, String itemPath) parseValue, {
    String path = r'$',
    bool skipInvalidItems = false,
  }) {
    final map = expectMap(value, path);
    final result = <String, V>{};
    for (final entry in map.entries) {
      final entryPath = '$path.${entry.key}';
      if (skipInvalidItems) {
        try {
          result[entry.key] = parseValue(entry.value, entryPath);
        } on Object {
          // Intentionally skipped.
        }
      } else {
        result[entry.key] = parseValue(entry.value, entryPath);
      }
    }
    return result;
  }

  /// Reads a required field from [json].
  ///
  /// Honors [defaultOnNull] (`x-deserialize-default-on-null`) and
  /// [defaultOnError] (`x-deserialize-default-on-error`) when [defaultValue] is
  /// provided.
  static T readRequired<T>(
    Map<String, Object?> json,
    String key,
    T Function(Object? value, String path) parse, {
    String parentPath = r'$',
    bool defaultOnNull = false,
    bool defaultOnError = false,
    T Function()? defaultValue,
  }) {
    final path = '$parentPath.$key';
    if (!json.containsKey(key)) {
      if (defaultValue != null && (defaultOnNull || defaultOnError)) {
        return defaultValue();
      }
      throw AcpFormatException(
        path: path,
        message: 'Missing required field "$key"',
      );
    }
    final raw = json[key];
    if (raw == null && defaultOnNull && defaultValue != null) {
      return defaultValue();
    }
    if (defaultOnError && defaultValue != null) {
      try {
        return parse(raw, path);
      } on Object {
        return defaultValue();
      }
    }
    return parse(raw, path);
  }

  /// Reads an optional nullable field from [json].
  ///
  /// Missing keys and explicit `null` both evaluate to `null`. When
  /// [defaultOnError] is `true`, parsing errors return `null` instead of
  /// throwing.
  static T? readOptional<T>(
    Map<String, Object?> json,
    String key,
    T Function(Object? value, String path) parse, {
    String parentPath = r'$',
    bool defaultOnError = false,
  }) {
    final raw = json[key];
    if (raw == null) return null;
    final path = '$parentPath.$key';
    if (defaultOnError) {
      try {
        return parse(raw, path);
      } on Object {
        return null;
      }
    }
    return parse(raw, path);
  }

  /// Reads an optional non-nullable field with a fallback [defaultValue].
  ///
  /// Missing keys and explicit `null` (when [defaultOnNull] is `true`, or
  /// always for optional defaulted fields) return [defaultValue]. When
  /// [defaultOnError] is `true`, parsing errors also return [defaultValue].
  static T readWithDefault<T>(
    Map<String, Object?> json,
    String key,
    T Function(Object? value, String path) parse,
    T Function() defaultValue, {
    String parentPath = r'$',
    bool defaultOnNull = true,
    bool defaultOnError = false,
  }) {
    if (!json.containsKey(key)) return defaultValue();
    final raw = json[key];
    if (raw == null) {
      if (defaultOnNull) return defaultValue();
      if (defaultOnError) return defaultValue();
    }
    final path = '$parentPath.$key';
    if (defaultOnError) {
      try {
        return parse(raw, path);
      } on Object {
        return defaultValue();
      }
    }
    return parse(raw, path);
  }

  /// Returns a new map with all keys in [keysToOmit] removed.
  ///
  /// Used by tagged/composite union decoders so discriminator keys and parent
  /// base fields do not leak into a delegated payload object's `extra` map.
  static Map<String, Object?> omitKeys(
    Map<String, Object?> map,
    Set<String> keysToOmit,
  ) {
    if (keysToOmit.isEmpty) return map;
    var needsCopy = false;
    for (final key in keysToOmit) {
      if (map.containsKey(key)) {
        needsCopy = true;
        break;
      }
    }
    if (!needsCopy) return map;
    return <String, Object?>{
      for (final entry in map.entries)
        if (!keysToOmit.contains(entry.key)) entry.key: entry.value,
    };
  }

  /// Returns an unmodifiable map containing all entries in [json] whose keys
  /// are not in [knownKeys] (or [ignoredKeys]).
  ///
  /// Returns an empty `const {}` map when there are no extra keys, avoiding
  /// unnecessary allocations in the common case.
  static Map<String, Object?> extractExtra(
    Map<String, Object?> json,
    Set<String> knownKeys, [
    Set<String> ignoredKeys = const <String>{},
  ]) {
    if (json.isEmpty) return const <String, Object?>{};
    Map<String, Object?>? extra;
    final hasIgnored = ignoredKeys.isNotEmpty;
    for (final entry in json.entries) {
      final key = entry.key;
      if (!knownKeys.contains(key) &&
          (!hasIgnored || !ignoredKeys.contains(key))) {
        (extra ??= <String, Object?>{})[key] = entry.value;
      }
    }
    return extra == null ? const <String, Object?>{} : Map.unmodifiable(extra);
  }

  /// Deep structural equality for arbitrary JSON values, collections, and
  /// generated model objects.
  static bool deepEquals(Object? a, Object? b) {
    if (identical(a, b)) return true;
    if (a is List && b is List) {
      if (a.length != b.length) return false;
      for (var i = 0; i < a.length; i++) {
        if (!deepEquals(a[i], b[i])) return false;
      }
      return true;
    }
    if (a is Map && b is Map) {
      if (a.length != b.length) return false;
      for (final entry in a.entries) {
        if (!b.containsKey(entry.key)) return false;
        if (!deepEquals(entry.value, b[entry.key])) return false;
      }
      return true;
    }
    if (a is Set && b is Set) {
      if (a.length != b.length) return false;
      for (final item in a) {
        if (!b.contains(item)) return false;
      }
      return true;
    }
    return a == b;
  }

  /// Deep structural hash code compatible with [deepEquals].
  static int deepHash(Object? value) {
    if (value is List) {
      return Object.hashAll(value.map(deepHash));
    }
    if (value is Map) {
      // Order-independent hash across map entries.
      var hash = 0;
      for (final entry in value.entries) {
        hash =
            (hash + Object.hash(entry.key, deepHash(entry.value))) & 0x3fffffff;
      }
      return hash;
    }
    if (value is Set) {
      return Object.hashAllUnordered(value.map(deepHash));
    }
    return value.hashCode;
  }
}
