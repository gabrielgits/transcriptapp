import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';

/// Exams, their questions (answer key) and results (`tests`, written by functions).
class AdminExamsServices {
  AdminExamsServices(this._firestore);

  final FirestoreDatasource _firestore;

  Future<List<Map<String, dynamic>>> getExams(String courseId) => _firestore.getCollection(
        'exams',
        where: [FirestoreFilter.equals('courseId', courseId)],
        orderBy: const [FirestoreOrder('createdAt', descending: true)],
      );

  Future<Map<String, dynamic>?> getExam(String id) => _firestore.getDocument('exams/$id');

  Future<String> createExam(Map<String, dynamic> data) =>
      _firestore.addDocument('exams', data, serverTimestamps: const {'createdAt'});

  Future<void> updateExam(String id, Map<String, dynamic> data) => _firestore.updateDocument('exams/$id', data);

  Future<List<Map<String, dynamic>>> getQuestions(String examId) => _firestore.getCollection(
        'exams/$examId/questions',
        orderBy: const [FirestoreOrder('order')],
      );

  String newQuestionId(String examId) => _firestore.newDocumentId('exams/$examId/questions');

  Future<void> setQuestion(String examId, String id, Map<String, dynamic> data) =>
      _firestore.setDocument('exams/$examId/questions/$id', data);

  /// Tests of an exam; `courseId` is required by the rules for teachers.
  Future<List<Map<String, dynamic>>> getExamTests({required String examId, required String courseId}) =>
      _firestore.getCollection(
        'tests',
        where: [
          FirestoreFilter.equals('examId', examId),
          FirestoreFilter.equals('courseId', courseId),
        ],
      );

  /// Latest submitted tests of a course (index courseId+status+finishedAt).
  Future<List<Map<String, dynamic>>> getLatestResults(String courseId, {required int limit}) =>
      _firestore.getCollection(
        'tests',
        where: [
          FirestoreFilter.equals('courseId', courseId),
          const FirestoreFilter.equals('status', 'finished'),
        ],
        orderBy: const [FirestoreOrder('finishedAt', descending: true)],
        limit: limit,
      );

  Future<List<Map<String, dynamic>>> getTestAnswers(String testId) => _firestore.getCollection('tests/$testId/answers');

  Future<void> commit(List<FirestoreWrite> writes) => _firestore.commitBatch(writes);
}
