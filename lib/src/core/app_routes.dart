import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_courses_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_dashboard_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_exam_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_exams_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_lesson_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_lessons_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_notifications_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_shell.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_staff_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_student_detail_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_students_screen.dart';
import 'package:transcriptapp/src/features/admin/ui/screens/admin_test_answers_screen.dart';
import 'package:transcriptapp/src/features/attendances/ui/screens/attendances_list_screen.dart';
import 'package:transcriptapp/src/features/auth/ui/screens/change_password_view.dart';
import 'package:transcriptapp/src/features/auth/ui/screens/edit_profile_view.dart';
import 'package:transcriptapp/src/features/auth/ui/screens/login_screen.dart';
import 'package:transcriptapp/src/features/auth/ui/screens/profile_screen.dart';
import 'package:transcriptapp/src/features/auth/ui/screens/signup_view.dart';
import 'package:transcriptapp/src/features/auth/ui/view_models/session_view_model.dart';
import 'package:transcriptapp/src/features/dailypoints/ui/screens/dailypoints_list_screen.dart';
import 'package:transcriptapp/src/features/home/ui/screens/app_init.dart';
import 'package:transcriptapp/src/features/home/ui/screens/about_screen.dart';
import 'package:transcriptapp/src/features/home/ui/screens/home_screen.dart';
import 'package:transcriptapp/src/features/home/ui/screens/student_shell.dart';
import 'package:transcriptapp/src/features/notifications/ui/screens/notifications_screen.dart';
import 'package:transcriptapp/src/features/testes/domain/models/teste_model.dart';
import 'package:transcriptapp/src/features/testes/ui/screens/teste_play_screen.dart';
import 'package:transcriptapp/src/features/testes/ui/screens/teste_view_screen.dart';
import 'package:transcriptapp/src/features/testes/ui/screens/testes_screen.dart';

/// Routes reachable without a student session.
const publicRoutes = {'/init', '/login', '/login/signup'};

/// Admin-area routes reserved to admins (teachers are sent to `/admin`).
const adminOnlyRoutes = {'/admin/staff'};

/// Pure redirect logic driven by the Firebase Auth session:
/// - signed out (or no profile) -> `/init` (landing / login), public routes allowed;
/// - students -> `/home` from public routes, never `/admin`;
/// - teachers / admins -> `/admin` (teachers never reach [adminOnlyRoutes]).
String? sessionRedirect(SessionState session, String location) {
  final isAdminRoute = location == '/admin' || location.startsWith('/admin/');
  switch (session.status) {
    case SessionStatus.loading:
      return publicRoutes.contains(location) ? null : '/init';
    case SessionStatus.signedOut:
    case SessionStatus.profileMissing:
      return publicRoutes.contains(location) ? null : '/init';
    case SessionStatus.student:
      return publicRoutes.contains(location) || isAdminRoute ? '/home' : null;
    case SessionStatus.staff:
      if (!isAdminRoute) return '/admin';
      final adminOnly = adminOnlyRoutes.any((r) => location == r || location.startsWith('$r/'));
      return adminOnly && session.user?.role != 'admin' ? '/admin' : null;
  }
}

/// Root navigator: full-screen pages pushed above the student shell.
final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final session = ValueNotifier<SessionState>(ref.read(sessionProvider));
  ref.listen<SessionState>(sessionProvider, (_, next) => session.value = next);

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/init',
    refreshListenable: session,
    redirect: (context, state) => sessionRedirect(session.value, state.matchedLocation),
    routes: [
      GoRoute(
        path: '/init',
        name: 'init',
        builder: (context, state) => const AppInit(),
      ),
      ShellRoute(
        builder: (context, state, child) => AdminShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: '/admin',
            name: 'admin',
            pageBuilder: (context, state) => _section(state, const AdminDashboardScreen()),
          ),
          GoRoute(
            path: '/admin/courses',
            name: 'admin-courses',
            pageBuilder: (context, state) => _section(state, const AdminCoursesScreen()),
          ),
          GoRoute(
            path: '/admin/staff',
            name: 'admin-staff',
            pageBuilder: (context, state) => _section(state, const AdminStaffScreen()),
          ),
          GoRoute(
            path: '/admin/students',
            name: 'admin-students',
            pageBuilder: (context, state) => _section(state, const AdminStudentsScreen()),
            routes: [
              GoRoute(
                path: ':studentId',
                name: 'admin-student',
                builder: (context, state) => AdminStudentDetailScreen(studentId: state.pathParameters['studentId']!),
              ),
            ],
          ),
          GoRoute(
            path: '/admin/lessons',
            name: 'admin-lessons',
            pageBuilder: (context, state) => _section(state, const AdminLessonsScreen()),
            routes: [
              GoRoute(
                path: ':lessonId',
                name: 'admin-lesson',
                builder: (context, state) => AdminLessonScreen(lessonId: state.pathParameters['lessonId']!),
              ),
            ],
          ),
          GoRoute(
            path: '/admin/exams',
            name: 'admin-exams',
            pageBuilder: (context, state) => _section(state, const AdminExamsScreen()),
            routes: [
              GoRoute(
                path: ':examId',
                name: 'admin-exam',
                builder: (context, state) => AdminExamScreen(examId: state.pathParameters['examId']!),
                routes: [
                  GoRoute(
                    path: 'tests/:testId',
                    name: 'admin-test',
                    builder: (context, state) => AdminTestAnswersScreen(
                      examId: state.pathParameters['examId']!,
                      testId: state.pathParameters['testId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/admin/notifications',
            name: 'admin-notifications',
            pageBuilder: (context, state) => _section(state, const AdminNotificationsScreen()),
          ),
        ],
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
        routes: [
          GoRoute(
            path: 'signup',
            name: 'signup',
            builder: (context, state) => const SignupView(),
          ),
        ],
      ),
      // Student area: the five tabs share the floating bottom navigation.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => StudentShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (context, state) => const HomeView(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/attendances',
              name: 'attendances',
              builder: (context, state) => const AttendancesListScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/testes',
              name: 'testes',
              builder: (context, state) => const TestesListScreen(),
              routes: [
                GoRoute(
                  path: 'testesdetail',
                  name: 'testes-detail',
                  parentNavigatorKey: rootNavigatorKey,
                  redirect: (context, state) => state.extra is Map ? null : '/testes',
                  builder: (context, state) {
                    final teste = (state.extra! as Map)['teste'] as TesteModel;
                    return TesteDetailPage(teste: teste);
                  },
                ),
                GoRoute(
                  path: 'testesplay',
                  name: 'testes-play',
                  parentNavigatorKey: rootNavigatorKey,
                  redirect: (context, state) => state.extra is Map ? null : '/testes',
                  builder: (context, state) {
                    final testeId = (state.extra! as Map)['testeId'] as String;
                    return TestePlayScreen(testeId: testeId);
                  },
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/dailypoints',
              name: 'dailypoints',
              builder: (context, state) => const DailypointsListScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (context, state) => const ProfileView(),
              routes: [
                GoRoute(
                  path: 'edit',
                  name: 'profile-edit',
                  parentNavigatorKey: rootNavigatorKey,
                  builder: (context, state) => const EditProfileView(),
                ),
                GoRoute(
                  path: 'password',
                  name: 'changepassword',
                  parentNavigatorKey: rootNavigatorKey,
                  builder: (context, state) => const ChangePasswordView(),
                ),
                GoRoute(
                  path: 'about',
                  name: 'about',
                  parentNavigatorKey: rootNavigatorKey,
                  builder: (context, state) => const AboutScreen(),
                ),
              ],
            ),
          ]),
        ],
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    session.dispose();
  });
  return router;
});

/// Admin sections switch without a transition (they share the shell).
Page<void> _section(GoRouterState state, Widget child) => NoTransitionPage<void>(key: state.pageKey, child: child);
