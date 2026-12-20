import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

/// Parses the date representations the backend can produce:
/// - Firestore [Timestamp] (documents),
/// - ISO-8601 strings (callable function results),
/// - `{seconds|_seconds, nanoseconds|_nanoseconds}` maps (serialised Timestamps),
/// - epoch milliseconds, [DateTime], or `null`.
DateTime? parseFirestoreDate(Object? value) {
  return switch (value) {
    null => null,
    Timestamp() => value.toDate(),
    DateTime() => value,
    String() => DateTime.tryParse(value),
    int() => DateTime.fromMillisecondsSinceEpoch(value),
    Map() => _fromSecondsMap(value),
    _ => null,
  };
}

DateTime? _fromSecondsMap(Map value) {
  final seconds = value['seconds'] ?? value['_seconds'];
  final nanos = value['nanoseconds'] ?? value['_nanoseconds'] ?? 0;
  if (seconds is! num || nanos is! num) return null;
  return DateTime.fromMicrosecondsSinceEpoch(
    seconds.toInt() * 1000000 + nanos.toInt() ~/ 1000,
  );
}

/// Epoch used when a required date is missing.
final DateTime kMissingDate = DateTime.fromMillisecondsSinceEpoch(0);

/// [JsonConverter] for required [DateTime] fields stored as Firestore timestamps.
///
/// Missing / unparsable values become [kMissingDate]. Serialises to ISO-8601
/// so models stay JSON-encodable.
class TimestampConverter implements JsonConverter<DateTime, Object?> {
  const TimestampConverter();

  @override
  DateTime fromJson(Object? json) => parseFirestoreDate(json) ?? kMissingDate;

  @override
  Object? toJson(DateTime object) => object.toIso8601String();
}

/// [JsonConverter] for optional [DateTime] fields stored as Firestore timestamps.
class NullableTimestampConverter implements JsonConverter<DateTime?, Object?> {
  const NullableTimestampConverter();

  @override
  DateTime? fromJson(Object? json) => parseFirestoreDate(json);

  @override
  Object? toJson(DateTime? object) => object?.toIso8601String();
}
