import 'package:cloud_firestore/cloud_firestore.dart';

import '../../utils/app_exception.dart';

/// Equality / membership filter for [FirestoreDatasource] queries.
class FirestoreFilter {
  const FirestoreFilter.equals(this.field, Object this.value) : whereIn = null;
  const FirestoreFilter.whereIn(this.field, List<Object> this.whereIn)
      : value = null;

  final String field;
  final Object? value;
  final List<Object>? whereIn;
}

/// Ordering for [FirestoreDatasource] queries.
class FirestoreOrder {
  const FirestoreOrder(this.field, {this.descending = false});

  final String field;
  final bool descending;
}

enum FirestoreWriteType { set, update, delete }

/// One write of a [FirestoreDatasource.commitBatch] call.
///
/// Field names listed in [serverTimestamps] are set to the server commit time,
/// which keeps write builders free of Firebase types (and unit-testable).
class FirestoreWrite {
  const FirestoreWrite.set(
    this.path,
    Map<String, dynamic> this.data, {
    this.merge = false,
    this.serverTimestamps = const {},
  }) : type = FirestoreWriteType.set;

  const FirestoreWrite.update(
    this.path,
    Map<String, dynamic> this.data, {
    this.serverTimestamps = const {},
  })  : type = FirestoreWriteType.update,
        merge = false;

  const FirestoreWrite.delete(this.path)
      : type = FirestoreWriteType.delete,
        data = null,
        merge = false,
        serverTimestamps = const {};

  final FirestoreWriteType type;
  final String path;
  final Map<String, dynamic>? data;
  final bool merge;
  final Set<String> serverTimestamps;

  @override
  String toString() => 'FirestoreWrite.${type.name}($path, $data, merge: $merge, ts: $serverTimestamps)';
}

/// Thin wrapper around [FirebaseFirestore] that returns plain JSON maps.
///
/// Every map gets the document id under `id`. Firebase errors are rethrown
/// as [AppException].
class FirestoreDatasource {
  FirestoreDatasource(this._db);

  final FirebaseFirestore _db;

  /// Placeholder resolved by the server to the commit time.
  static Object get serverTimestamp => FieldValue.serverTimestamp();

  static Map<String, dynamic> _toJson(DocumentSnapshot<Map<String, dynamic>> doc) {
    return <String, dynamic>{...?doc.data(), 'id': doc.id};
  }

  Query<Map<String, dynamic>> _query(
    String collection, {
    List<FirestoreFilter> where = const [],
    List<FirestoreOrder> orderBy = const [],
    int? limit,
  }) {
    Query<Map<String, dynamic>> query = _db.collection(collection);
    for (final filter in where) {
      query = filter.whereIn != null
          ? query.where(filter.field, whereIn: filter.whereIn)
          : query.where(filter.field, isEqualTo: filter.value);
    }
    for (final order in orderBy) {
      query = query.orderBy(order.field, descending: order.descending);
    }
    if (limit != null) query = query.limit(limit);
    return query;
  }

  /// Reads one document; returns `null` when it does not exist.
  Future<Map<String, dynamic>?> getDocument(String path) => _guard(() async {
        final doc = await _db.doc(path).get();
        return doc.exists ? _toJson(doc) : null;
      });

  /// Live document; emits `null` while it does not exist.
  Stream<Map<String, dynamic>?> watchDocument(String path) => _db
      .doc(path)
      .snapshots()
      .map((doc) => doc.exists ? _toJson(doc) : null)
      .handleError((Object e) => throw _map(e));

  Future<List<Map<String, dynamic>>> getCollection(
    String collection, {
    List<FirestoreFilter> where = const [],
    List<FirestoreOrder> orderBy = const [],
    int? limit,
  }) =>
      _guard(() async {
        final snap = await _query(collection, where: where, orderBy: orderBy, limit: limit).get();
        return snap.docs.map(_toJson).toList();
      });

  Stream<List<Map<String, dynamic>>> watchCollection(
    String collection, {
    List<FirestoreFilter> where = const [],
    List<FirestoreOrder> orderBy = const [],
    int? limit,
  }) =>
      _query(collection, where: where, orderBy: orderBy, limit: limit)
          .snapshots()
          .map((snap) => snap.docs.map(_toJson).toList())
          .handleError((Object e) => throw _map(e));

  Future<void> setDocument(String path, Map<String, dynamic> data, {bool merge = false}) =>
      _guard(() => _db.doc(path).set(data, SetOptions(merge: merge)));

  Future<void> updateDocument(String path, Map<String, dynamic> data) =>
      _guard(() => _db.doc(path).update(data));

  /// Generates a new auto-id for [collection] without writing.
  String newDocumentId(String collection) => _db.collection(collection).doc().id;

  /// Creates a document with an auto-id and returns that id.
  Future<String> addDocument(
    String collection,
    Map<String, dynamic> data, {
    Set<String> serverTimestamps = const {},
  }) =>
      _guard(() async {
        final ref = await _db.collection(collection).add(_withTimestamps(data, serverTimestamps));
        return ref.id;
      });

  Future<void> deleteDocument(String path) => _guard(() => _db.doc(path).delete());

  /// Commits [writes] atomically per chunk of [chunkSize] (Firestore allows 500 per batch).
  Future<void> commitBatch(List<FirestoreWrite> writes, {int chunkSize = 450}) => _guard(() async {
        for (var i = 0; i < writes.length; i += chunkSize) {
          final batch = _db.batch();
          for (final write in writes.skip(i).take(chunkSize)) {
            final ref = _db.doc(write.path);
            switch (write.type) {
              case FirestoreWriteType.set:
                batch.set(
                  ref,
                  _withTimestamps(write.data!, write.serverTimestamps),
                  SetOptions(merge: write.merge),
                );
              case FirestoreWriteType.update:
                batch.update(ref, _withTimestamps(write.data!, write.serverTimestamps));
              case FirestoreWriteType.delete:
                batch.delete(ref);
            }
          }
          await batch.commit();
        }
      });

  static Map<String, dynamic> _withTimestamps(Map<String, dynamic> data, Set<String> fields) {
    if (fields.isEmpty) return data;
    return {...data, for (final f in fields) f: FieldValue.serverTimestamp()};
  }

  static Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseException catch (e) {
      throw _map(e);
    }
  }

  static Object _map(Object e) => e is FirebaseException
      ? AppException(e.code, e.message ?? e.code)
      : e;
}
