import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';

class AdminCoursesServices {
  AdminCoursesServices(this._firestore);

  final FirestoreDatasource _firestore;

  static const _collection = 'courses';

  Future<List<Map<String, dynamic>>> getAllCourses() => _firestore.getCollection(
        _collection,
        orderBy: const [FirestoreOrder('name')],
      );

  /// Courses taught by [teacherId].
  ///
  /// Security rules cannot evaluate a `courses` *list* query for teachers
  /// (`teachesCourse()` needs the document id), so the ids come from the public
  /// catalogue and each course is read individually; courses the teacher does
  /// not teach fail with `permission-denied` and are skipped.
  Future<List<Map<String, dynamic>>> getTeacherCourses(String teacherId) async {
    final catalog = await _firestore.getCollection('courseCatalog');
    final docs = await Future.wait(catalog.map((c) async {
      try {
        return await _firestore.getDocument('$_collection/${c['id']}');
      } on AppException catch (e) {
        if (e.code == 'permission-denied' || e.code == 'not-found') return null;
        rethrow;
      }
    }));
    return [
      for (final doc in docs)
        if (doc != null && doc['teacherId'] == teacherId) doc,
    ];
  }

  Future<String> createCourse(Map<String, dynamic> data) => _firestore.addDocument(_collection, data);

  Future<void> updateCourse(String id, Map<String, dynamic> data) =>
      _firestore.updateDocument('$_collection/$id', data);

  Future<void> deleteCourse(String id) => _firestore.deleteDocument('$_collection/$id');
}
