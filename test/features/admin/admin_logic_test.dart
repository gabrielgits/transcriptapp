import 'package:flutter_test/flutter_test.dart';
import 'package:transcriptapp/src/core/app_routes.dart';
import 'package:transcriptapp/src/features/admin/domain/logic/dashboard_logic.dart';
import 'package:transcriptapp/src/features/admin/domain/logic/exam_status.dart';
import 'package:transcriptapp/src/features/admin/domain/models/admin_exam_model.dart';
import 'package:transcriptapp/src/features/admin/domain/models/student_stats_model.dart';
import 'package:transcriptapp/src/features/admin/domain/models/user_account_model.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_shell.dart';
import 'package:transcriptapp/src/features/auth/domain/models/student_model.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';

void main() {
  test('exam lifecycle only moves forward one step', () {
    expect(ExamStatus.next('pending'), 'ongoing');
    expect(ExamStatus.next('ongoing'), 'finished');
    expect(ExamStatus.next('finished'), isNull);
    expect(ExamStatus.canTransition('pending', 'finished'), isFalse);
    expect(ExamStatus.canTransition('ongoing', 'pending'), isFalse);
    expect(const AdminExamModel(status: 'pending').questionsLocked, isFalse);
    expect(const AdminExamModel(status: 'ongoing').questionsLocked, isTrue);
  });

  group('DashboardLogic', () {
    const students = [UserAccountModel(id: 'a', name: 'Ana'), UserAccountModel(id: 'b', name: 'Bruno')];

    test('averageFinal ignores students without stats and other courses', () {
      final stats = {
        'a': const StudentStatsModel(finalAverage: 12),
        'b': const StudentStatsModel(finalAverage: 15),
        'x': const StudentStatsModel(finalAverage: 0),
      };
      expect(DashboardLogic.averageFinal(students, stats), 13.5);
      expect(DashboardLogic.averageFinal(students, const {}), isNull);
    });

    test('openExamCount counts pending and ongoing', () {
      expect(
        DashboardLogic.openExamCount(const [
          AdminExamModel(status: 'pending'),
          AdminExamModel(status: 'ongoing'),
          AdminExamModel(status: 'finished'),
        ]),
        2,
      );
    });
  });

  group('admin routing', () {
    const teacher = SessionState(
      SessionStatus.staff,
      uid: 't',
      user: StudentModel(id: 't', role: 'teacher'),
    );
    const admin = SessionState(SessionStatus.staff, uid: 'a', user: StudentModel(id: 'a', role: 'admin'));

    test('teachers cannot open admin-only routes', () {
      expect(sessionRedirect(teacher, '/admin/staff'), '/admin');
      expect(sessionRedirect(teacher, '/admin/exams/e1'), isNull);
      expect(sessionRedirect(admin, '/admin/staff'), isNull);
    });

    test('section and parent resolution', () {
      expect(AdminSection.of('/admin'), AdminSection.dashboard);
      expect(AdminSection.of('/admin/exams/e1/tests/t1'), AdminSection.exams);
      expect(AdminSection.of('/admin/students/s1'), AdminSection.students);
      expect(adminParentLocation('/admin/exams'), isNull);
      expect(adminParentLocation('/admin/exams/e1'), '/admin/exams');
      expect(adminParentLocation('/admin/exams/e1/tests/t1'), '/admin/exams/e1');
    });
  });
}
