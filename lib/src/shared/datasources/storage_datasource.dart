import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

import '../../utils/app_exception.dart';

/// Uploads files to Firebase Storage and returns their download URLs.
class StorageDatasource {
  StorageDatasource(this._storage);

  final FirebaseStorage _storage;

  Future<String> uploadBytes(
    String path,
    Uint8List bytes, {
    required String contentType,
  }) async {
    try {
      final ref = _storage.ref(path);
      await ref.putData(bytes, SettableMetadata(contentType: contentType));
      return await ref.getDownloadURL();
    } on FirebaseException catch (e) {
      throw AppException(e.code, e.message ?? e.code);
    }
  }
}
