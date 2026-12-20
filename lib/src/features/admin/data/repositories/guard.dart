import 'package:transcriptapp/src/utils/result.dart';

/// Runs [action] and wraps its value / exception in a [Result].
Future<Result<T>> guard<T>(Future<T> Function() action) async {
  try {
    return Result.ok(await action());
  } on Exception catch (e) {
    return Result.error(e);
  }
}
