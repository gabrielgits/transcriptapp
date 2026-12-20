import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';

/// Lessons (`classes`) and their per-student records (attendances, daily points).
class AdminLessonsServices {
  AdminLessonsServices(this._firestore);

  final FirestoreDatasource _firestore;

  Future<List<Map<String, dynamic>>> getLessons(String courseId) => _firestore.getCollection(
        'classes',
        where: [FirestoreFilter.equals('courseId', courseId)],
        orderBy: const [FirestoreOrder('date', descending: true)],
      );

  Future<Map<String, dynamic>?> getLesson(String id) => _firestore.getDocument('classes/$id');

  Future<String> createLesson(Map<String, dynamic> data) => _firestore.addDocument('classes', data);

  Future<void> updateLesson(String id, Map<String, dynamic> data) => _firestore.updateDocument('classes/$id', data);

  /// Records (`attendances` / `dailypoints`) of one lesson.
  Future<List<Map<String, dynamic>>> getLessonRecords(
    String collection, {
    required String courseId,
    required String classeId,
  }) =>
      _firestore.getCollection(
        collection,
        where: [
          FirestoreFilter.equals('courseId', courseId),
          FirestoreFilter.equals('classeId', classeId),
        ],
      );

  Future<void> commit(List<FirestoreWrite> writes) => _firestore.commitBatch(writes);
}
