import 'package:cloud_functions/cloud_functions.dart';

import '../../utils/app_exception.dart';

/// Calls HTTPS callable Cloud Functions and returns JSON-friendly values
/// (`Map<String, dynamic>` / `List<dynamic>`), mapping errors to [AppException].
class FunctionsDatasource {
  FunctionsDatasource(this._functions);

  final FirebaseFunctions _functions;

  Future<Object?> call(String name, [Map<String, dynamic>? data]) async {
    try {
      final result = await _functions.httpsCallable(name).call<Object?>(data);
      return normalizeJson(result.data);
    } on FirebaseFunctionsException catch (e) {
      throw AppException(e.code, e.message ?? e.code);
    }
  }

  Future<Map<String, dynamic>> callForMap(String name, [Map<String, dynamic>? data]) async {
    final result = await call(name, data);
    if (result is Map<String, dynamic>) return result;
    throw AppException('invalid-response', 'Unexpected response from "$name".');
  }

  Future<List<dynamic>> callForList(String name, [Map<String, dynamic>? data]) async {
    final result = await call(name, data);
    if (result is List) return result;
    throw AppException('invalid-response', 'Unexpected response from "$name".');
  }

  /// Platform channels return `Map<Object?, Object?>`; json_serializable expects
  /// `Map<String, dynamic>`. Converts recursively.
  static Object? normalizeJson(Object? value) {
    if (value is Map) {
      return value.map<String, dynamic>((k, v) => MapEntry(k.toString(), normalizeJson(v)));
    }
    if (value is List) return value.map(normalizeJson).toList();
    return value;
  }
}
