import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transcriptapp/src/utils/timestamp_converter.dart';

void main() {
  final date = DateTime.utc(2026, 3, 14, 9, 26, 53);

  group('TimestampConverter', () {
    const converter = TimestampConverter();

    test('parses Firestore Timestamp', () {
      expect(converter.fromJson(Timestamp.fromDate(date)).toUtc(), date);
    });

    test('parses ISO-8601 strings (callable results)', () {
      expect(converter.fromJson('2026-03-14T09:26:53.000Z').toUtc(), date);
    });

    test('parses serialised {_seconds, _nanoseconds} maps', () {
      final seconds = date.millisecondsSinceEpoch ~/ 1000;
      expect(converter.fromJson({'_seconds': seconds, '_nanoseconds': 0}).toUtc(), date);
      expect(converter.fromJson({'seconds': seconds, 'nanoseconds': 0}).toUtc(), date);
    });

    test('parses epoch milliseconds and DateTime', () {
      expect(converter.fromJson(date.millisecondsSinceEpoch).toUtc(), date);
      expect(converter.fromJson(date), date);
    });

    test('falls back to the epoch for null or garbage', () {
      expect(converter.fromJson(null), kMissingDate);
      expect(converter.fromJson('not a date'), kMissingDate);
    });

    test('serialises to ISO-8601 and round-trips', () {
      final json = converter.toJson(date);
      expect(json, '2026-03-14T09:26:53.000Z');
      expect(converter.fromJson(json), date);
    });
  });

  group('NullableTimestampConverter', () {
    const converter = NullableTimestampConverter();

    test('keeps null', () {
      expect(converter.fromJson(null), isNull);
      expect(converter.toJson(null), isNull);
    });

    test('parses Timestamp', () {
      expect(converter.fromJson(Timestamp.fromDate(date))?.toUtc(), date);
    });
  });
}
