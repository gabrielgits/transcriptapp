import 'package:transcriptapp/src/utils/result.dart';

/// Returns the value of [result] or throws its error (for `AsyncValue` providers).
T unwrap<T>(Result<T> result) => switch (result) {
      Ok(:final value) => value,
      Error(:final error) => throw error,
    };
