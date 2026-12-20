/// Backend-agnostic error raised by the data layer.
///
/// [code] mirrors Firebase error codes (`permission-denied`, `not-found`,
/// `failed-precondition`, `deadline-exceeded`, `wrong-password`, …) so the UI
/// can map them to localised messages without importing Firebase.
class AppException implements Exception {
  const AppException(this.code, [this.message = '']);

  final String code;
  final String message;

  @override
  String toString() => message.isEmpty ? code : message;
}
