import 'package:easy_localization/easy_localization.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';

/// Maps backend error codes to localised, user-friendly messages.
String errorMessage(Object? error) {
  final code = error is AppException ? error.code : null;
  final key = switch (code) {
    'invalid-credential' || 'wrong-password' || 'user-not-found' || 'invalid-email' =>
      'errors.invalidCredentials',
    'invalid-phone' => 'errors.invalidPhone',
    'email-already-in-use' || 'already-exists' => 'errors.alreadyRegistered',
    'weak-password' => 'errors.weakPassword',
    'too-many-requests' => 'errors.tooManyRequests',
    'network-request-failed' || 'unavailable' => 'errors.network',
    'permission-denied' => 'errors.permissionDenied',
    'requires-recent-login' => 'errors.recentLogin',
    'user-disabled' => 'errors.userDisabled',
    'profile-not-found' => 'errors.profileNotFound',
    'unauthenticated' => 'errors.unauthenticated',
    'reset-by-teacher' => 'login.forgotPasswordInfo',
    'failed-precondition' => 'testePlay.notAvailable',
    'deadline-exceeded' => 'testePlay.timeOver',
    'not-found' => 'errors.notFound',
    'invalid-image' => 'errors.invalidImage',
    _ => 'errors.generic',
  };
  return tr(key);
}
