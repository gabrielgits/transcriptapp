import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/shared/datasources/functions_datasource.dart';

/// Accounts (`users`), their stats and records. Account creation, password
/// reset and deletion go through callables (they touch Firebase Auth).
class AdminUsersServices {
  AdminUsersServices({
    required FirestoreDatasource firestore,
    required FunctionsDatasource functions,
  })  : _firestore = firestore,
        _functions = functions;

  final FirestoreDatasource _firestore;
  final FunctionsDatasource _functions;

  Future<List<Map<String, dynamic>>> getUsersByRoles(List<String> roles) => _firestore.getCollection(
        'users',
        where: [FirestoreFilter.whereIn('role', roles)],
      );

  /// Students of a course ordered by name (composite index role+courseId+name).
  Future<List<Map<String, dynamic>>> getStudents(String courseId) => _firestore.getCollection(
        'users',
        where: [
          const FirestoreFilter.equals('role', 'student'),
          FirestoreFilter.equals('courseId', courseId),
        ],
        orderBy: const [FirestoreOrder('name')],
      );

  Future<Map<String, dynamic>?> getUser(String uid) => _firestore.getDocument('users/$uid');

  Future<void> updateUser(String uid, Map<String, dynamic> data) => _firestore.updateDocument('users/$uid', data);

  Future<String> createUser(Map<String, dynamic> data) async {
    final result = await _functions.callForMap('createUser', data);
    return result['uid'] as String? ?? '';
  }

  Future<void> resetPassword(String uid, String password) =>
      _functions.call('resetUserPassword', {'uid': uid, 'password': password});

  Future<void> deleteUser(String uid) => _functions.call('deleteUser', {'uid': uid});

  Future<List<Map<String, dynamic>>> getCourseStats(String courseId) => _firestore.getCollection(
        'stats',
        where: [FirestoreFilter.equals('courseId', courseId)],
      );

  Future<Map<String, dynamic>?> getStudentStats(String studentId) => _firestore.getDocument('stats/$studentId');

  /// Records of one student, constrained by course so teachers pass the rules.
  /// Equality-only (no composite index); sort client-side.
  Future<List<Map<String, dynamic>>> getStudentRecords(
    String collection, {
    required String studentId,
    required String courseId,
  }) =>
      _firestore.getCollection(
        collection,
        where: [
          FirestoreFilter.equals('studentId', studentId),
          FirestoreFilter.equals('courseId', courseId),
        ],
      );
}
