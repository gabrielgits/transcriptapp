import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:transcriptapp/src/core/dependency.dart';
import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';

import '../../data/repositories/admin_exams_repository.dart';
import '../../data/repositories/admin_users_repository.dart';
import '../../domain/logic/dashboard_logic.dart';
import '../../domain/models/admin_views_models.dart';
import 'admin_courses_view_model.dart';
import 'admin_result.dart';

part 'admin_dashboard_view_model.g.dart';

/// Number of latest results shown per course.
const dashboardResultsLimit = 5;

@riverpod
Future<List<CourseDashboardModel>> adminDashboard(Ref ref) async {
  final courses = await ref.watch(staffCoursesProvider.future);
  return Future.wait(courses.map(_courseDashboard));
}

Future<CourseDashboardModel> _courseDashboard(CourseModel course) async {
  final users = getIt<AdminUsersRepository>();
  final exams = getIt<AdminExamsRepository>();
  final (students, stats, courseExams, latest) = await (
    users.getStudents(course.id),
    users.getCourseStats(course.id),
    exams.getExams(course.id),
    exams.getLatestResults(course.id, limit: dashboardResultsLimit),
  ).wait;
  return DashboardLogic.build(
    course: course,
    students: unwrap(students),
    stats: unwrap(stats),
    exams: unwrap(courseExams),
    latestTests: unwrap(latest),
  );
}
