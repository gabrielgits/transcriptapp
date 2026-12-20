import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:transcriptapp/src/shared/datasources/firestore_datasource.dart';
import 'package:transcriptapp/src/shared/datasources/storage_datasource.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';
import 'package:transcriptapp/src/utils/phone_email.dart';

/// Low-level auth/profile operations on Firebase Auth, Firestore and Storage.
/// Returns raw JSON maps; mapping to models happens in the repository.
class AuthFirebaseServices {
  AuthFirebaseServices({
    required FirebaseAuth auth,
    required FirestoreDatasource firestore,
    required StorageDatasource storage,
  })  : _auth = auth,
        _firestore = firestore,
        _storage = storage;

  final FirebaseAuth _auth;
  final FirestoreDatasource _firestore;
  final StorageDatasource _storage;

  String? get currentUserId => _auth.currentUser?.uid;

  Stream<String?> authStateChanges() => _auth.authStateChanges().map((u) => u?.uid);

  String _requireUid() {
    final uid = currentUserId;
    if (uid == null) throw const AppException('unauthenticated', 'Sign in required.');
    return uid;
  }

  /// Signs in with a phone number or an e-mail; returns the uid.
  Future<String> signIn({required String login, required String password}) =>
      _guard(() async {
        final email = _loginToEmail(login);
        final credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
        return credential.user!.uid;
      });

  /// Self sign-up for students (see docs/firebase-backend.md). Returns the uid.
  Future<String> signupStudent({
    required String name,
    required String phone,
    required String password,
    required String courseId,
  }) =>
      _guard(() async {
        final email = _loginToEmail(phone);
        final credential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
        final user = credential.user!;
        try {
          await _firestore.setDocument('users/${user.uid}', {
            'role': 'student',
            'name': name.trim(),
            'phone': normalizePhone(phone),
            'photo': '',
            'status': 'active',
            'courseId': courseId,
            'createdAt': FirestoreDatasource.serverTimestamp,
          });
        } catch (_) {
          // Without a profile the account is unusable: roll the account back.
          await user.delete();
          rethrow;
        }
        return user.uid;
      });

  Future<void> updatePassword({required String oldPassword, required String newPassword}) =>
      _guard(() async {
        final user = _auth.currentUser;
        final email = user?.email;
        if (user == null || email == null) {
          throw const AppException('unauthenticated', 'Sign in required.');
        }
        await user.reauthenticateWithCredential(
          EmailAuthProvider.credential(email: email, password: oldPassword),
        );
        await user.updatePassword(newPassword);
      });

  Future<void> signOut() => _guard(_auth.signOut);

  Future<Map<String, dynamic>?> getUser(String uid) => _firestore.getDocument('users/$uid');

  Stream<Map<String, dynamic>?> watchUser(String uid) => _firestore.watchDocument('users/$uid');

  /// Students can read their own course; staff without a course get `null`.
  Future<Map<String, dynamic>?> getCourse(String courseId) async {
    if (courseId.isEmpty) return null;
    try {
      return await _firestore.getDocument('courses/$courseId');
    } on AppException {
      return null;
    }
  }

  /// Public course list (`courseCatalog`) for the sign-up form.
  Future<List<Map<String, dynamic>>> getCourseCatalog() => _firestore.getCollection(
        'courseCatalog',
        orderBy: const [FirestoreOrder('name')],
      );

  /// Only `name` and `photo` are editable by the owner.
  Future<void> updateProfile({String? name, String? photo}) {
    final uid = _requireUid();
    return _firestore.updateDocument('users/$uid', {
      if (name != null) 'name': name.trim(),
      if (photo != null) 'photo': photo,
    });
  }

  /// Uploads `users/{uid}/avatar.{jpg|png|webp}` and returns its download URL.
  Future<String> uploadAvatar(Uint8List bytes, {required String contentType}) {
    final uid = _requireUid();
    final extension = switch (contentType) {
      'image/png' => 'png',
      'image/webp' => 'webp',
      'image/jpeg' => 'jpg',
      _ => throw const AppException('invalid-image', 'Unsupported image type.'),
    };
    return _storage.uploadBytes('users/$uid/avatar.$extension', bytes, contentType: contentType);
  }

  Future<Map<String, dynamic>?> getStats(String studentId) =>
      _firestore.getDocument('stats/$studentId');

  static String _loginToEmail(String login) {
    try {
      return loginToEmail(login);
    } on FormatException {
      throw const AppException('invalid-phone', 'Invalid phone number.');
    }
  }

  static Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseAuthException catch (e) {
      throw AppException(e.code, e.message ?? e.code);
    }
  }
}
