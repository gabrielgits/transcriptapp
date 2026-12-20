import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';

part 'admin_session_view_model.g.dart';

/// The signed-in teacher or admin.
class StaffIdentity extends Equatable {
  const StaffIdentity({required this.uid, required this.name, required this.email, required this.role});

  final String uid;
  final String name;
  final String email;

  /// 'teacher' | 'admin'
  final String role;

  bool get isAdmin => role == 'admin';

  @override
  List<Object?> get props => [uid, name, email, role];
}

/// `null` unless a staff member is signed in.
@Riverpod(keepAlive: true)
StaffIdentity? staffIdentity(Ref ref) {
  final user = ref.watch(sessionProvider.select((s) => s.user));
  if (user == null || !user.isStaff) return null;
  return StaffIdentity(uid: user.id, name: user.name, email: user.email, role: user.role);
}
