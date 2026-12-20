import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';

class NotificationsFirebaseServices {
  NotificationsFirebaseServices(this._firestore);

  final FirestoreDatasource _firestore;

  static const _collection = 'notifications';

  Stream<List<Map<String, dynamic>>> watchNotifications(String studentId) =>
      _firestore.watchCollection(
        _collection,
        where: [FirestoreFilter.equals('studentId', studentId)],
        orderBy: const [FirestoreOrder('date', descending: true)],
      );

  Stream<List<Map<String, dynamic>>> watchNew(String studentId) => _firestore.watchCollection(
        _collection,
        where: [
          FirestoreFilter.equals('studentId', studentId),
          const FirestoreFilter.equals('state', 'new'),
        ],
        orderBy: const [FirestoreOrder('date', descending: true)],
      );

  /// Students may only change `state`.
  Future<void> setState(String id, String state) =>
      _firestore.updateDocument('$_collection/$id', {'state': state});
}
