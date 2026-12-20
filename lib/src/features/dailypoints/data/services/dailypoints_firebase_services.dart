import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';

class DailypointsFirebaseServices {
  DailypointsFirebaseServices(this._firestore);

  final FirestoreDatasource _firestore;

  Future<List<Map<String, dynamic>>> getDailypoints(String studentId) => _firestore.getCollection(
        'dailypoints',
        where: [FirestoreFilter.equals('studentId', studentId)],
        orderBy: const [FirestoreOrder('createdAt', descending: true)],
      );

  Future<Map<String, dynamic>?> getStats(String studentId) =>
      _firestore.getDocument('stats/$studentId');
}
