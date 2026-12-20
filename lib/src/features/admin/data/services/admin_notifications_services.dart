import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';

class AdminNotificationsServices {
  AdminNotificationsServices(this._firestore);

  final FirestoreDatasource _firestore;

  /// Latest notifications of a course (index courseId+date desc).
  Future<List<Map<String, dynamic>>> getCourseNotifications(String courseId, {required int limit}) =>
      _firestore.getCollection(
        'notifications',
        where: [FirestoreFilter.equals('courseId', courseId)],
        orderBy: const [FirestoreOrder('date', descending: true)],
        limit: limit,
      );

  String newId() => _firestore.newDocumentId('notifications');

  Future<void> deleteNotification(String id) => _firestore.deleteDocument('notifications/$id');

  Future<void> commit(List<FirestoreWrite> writes) => _firestore.commitBatch(writes);
}
