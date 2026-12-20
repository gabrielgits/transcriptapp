import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/utils/app_exception.dart';

import '../../data/repositories/auth_repository.dart';
import '../../domain/models/student_model.dart';

part 'session_view_model.g.dart';

enum SessionStatus {
  /// Firebase Auth or the profile is still loading.
  loading,
  signedOut,

  /// Signed in, but `users/{uid}` does not exist (or cannot be read).
  profileMissing,
  student,

  /// Teacher or admin.
  staff,
}

class SessionState extends Equatable {
  const SessionState(this.status, {this.uid, this.user});

  final SessionStatus status;
  final String? uid;
  final StudentModel? user;

  bool get isSignedIn => uid != null;

  @override
  List<Object?> get props => [status, uid, user];
}

/// Firebase Auth uid (`null` when signed out).
@Riverpod(keepAlive: true)
Stream<String?> authUid(Ref ref) => getIt<AuthRepository>().authStateChanges();

/// Live `users/{uid}` profile of the signed-in user.
@Riverpod(keepAlive: true)
Stream<StudentModel?> sessionProfile(Ref ref) {
  final uid = ref.watch(authUidProvider).valueOrNull;
  if (uid == null) return Stream.value(null);
  return getIt<AuthRepository>().watchProfile(uid);
}

/// Combined session used for routing and to scope every student query.
@Riverpod(keepAlive: true)
SessionState session(Ref ref) {
  final uidAsync = ref.watch(authUidProvider);
  if (!uidAsync.hasValue) {
    return uidAsync.hasError
        ? const SessionState(SessionStatus.signedOut)
        : const SessionState(SessionStatus.loading);
  }
  final uid = uidAsync.value;
  if (uid == null) return const SessionState(SessionStatus.signedOut);

  final profile = ref.watch(sessionProfileProvider);
  final user = profile.valueOrNull;
  // Ignore a stale profile from a previous account while the new one loads.
  if (user != null && user.id == uid) {
    return SessionState(
      user.isStaff ? SessionStatus.staff : SessionStatus.student,
      uid: uid,
      user: user,
    );
  }
  if (profile.isLoading || (user != null && user.id != uid)) {
    return SessionState(SessionStatus.loading, uid: uid);
  }
  return SessionState(SessionStatus.profileMissing, uid: uid);
}

/// uid of the signed-in user, or `null`.
@Riverpod(keepAlive: true)
String? currentUid(Ref ref) => ref.watch(sessionProvider.select((s) => s.uid));

/// uid of the signed-in user; throws `unauthenticated` when signed out.
String requireUid(Ref ref) {
  final uid = ref.watch(currentUidProvider);
  if (uid == null) throw const AppException('unauthenticated', 'Sign in required.');
  return uid;
}
