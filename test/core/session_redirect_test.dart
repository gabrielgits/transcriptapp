import 'package:flutter_test/flutter_test.dart';
import 'package:transcriptapp/src/core/app_routes.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';

void main() {
  const signedOut = SessionState(SessionStatus.signedOut);
  const loading = SessionState(SessionStatus.loading);
  const student = SessionState(SessionStatus.student, uid: 'u1');
  const staff = SessionState(SessionStatus.staff, uid: 'u2');
  const missing = SessionState(SessionStatus.profileMissing, uid: 'u3');

  test('signed-out users stay on public routes and are sent to /init otherwise', () {
    expect(sessionRedirect(signedOut, '/login'), isNull);
    expect(sessionRedirect(signedOut, '/login/signup'), isNull);
    expect(sessionRedirect(signedOut, '/home'), '/init');
    expect(sessionRedirect(missing, '/testes'), '/init');
  });

  test('loading keeps public routes', () {
    expect(sessionRedirect(loading, '/init'), isNull);
    expect(sessionRedirect(loading, '/login/signup'), isNull);
  });

  test('students go home from public routes and cannot open /admin', () {
    expect(sessionRedirect(student, '/init'), '/home');
    expect(sessionRedirect(student, '/login'), '/home');
    expect(sessionRedirect(student, '/admin'), '/home');
    expect(sessionRedirect(student, '/login/profile'), isNull);
    expect(sessionRedirect(student, '/testes/testesplay'), isNull);
  });

  test('staff are always sent to /admin', () {
    expect(sessionRedirect(staff, '/init'), '/admin');
    expect(sessionRedirect(staff, '/home'), '/admin');
    expect(sessionRedirect(staff, '/admin'), isNull);
    expect(sessionRedirect(staff, '/admin/exams'), isNull);
  });
}
