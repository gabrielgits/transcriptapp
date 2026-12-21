/// Awaits [future] ignoring its error (pull-to-refresh only waits for reload).
Future<void> settle(Future<Object?> future) async {
  try {
    await future;
  } catch (_) {}
}
