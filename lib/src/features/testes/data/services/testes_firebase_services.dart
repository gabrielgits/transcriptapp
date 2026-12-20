import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/shared/datasources/functions_datasource.dart';

/// Tests are written only by Cloud Functions: reads go to Firestore,
/// start/submit go through the `startTest` / `submitTest` callables.
class TestesFirebaseServices {
  TestesFirebaseServices({
    required FirestoreDatasource firestore,
    required FunctionsDatasource functions,
  })  : _firestore = firestore,
        _functions = functions;

  final FirestoreDatasource _firestore;
  final FunctionsDatasource _functions;

  static const _collection = 'tests';

  Future<List<Map<String, dynamic>>> getTestes(String studentId) => _firestore.getCollection(
        _collection,
        where: [FirestoreFilter.equals('studentId', studentId)],
        orderBy: const [FirestoreOrder('createdAt', descending: true)],
      );

  Future<List<Map<String, dynamic>>> getClosedTestes(String studentId, {required int limit}) =>
      _firestore.getCollection(
        _collection,
        where: [
          FirestoreFilter.equals('studentId', studentId),
          const FirestoreFilter.whereIn('status', ['finished', 'missing']),
        ],
        orderBy: const [FirestoreOrder('createdAt', descending: true)],
        limit: limit,
      );

  Future<Map<String, dynamic>?> getTeste(String id) => _firestore.getDocument('$_collection/$id');

  Future<List<Map<String, dynamic>>> getStudentAnswers(String testeId) =>
      _firestore.getCollection('$_collection/$testeId/answers');

  Future<Map<String, dynamic>?> getStats(String studentId) =>
      _firestore.getDocument('stats/$studentId');

  Future<List<dynamic>> startTest(String testId) =>
      _functions.callForList('startTest', {'testId': testId});

  Future<Map<String, dynamic>> submitTest({
    required String testId,
    required Map<String, String> selectedAnswers,
  }) =>
      _functions.callForMap('submitTest', {
        'testId': testId,
        'selectedAnswers': selectedAnswers,
      });
}
