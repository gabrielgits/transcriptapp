import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_courses_repository.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_courses_repository_firebase.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_exams_repository.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_exams_repository_firebase.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_lessons_repository.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_lessons_repository_firebase.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_notifications_repository.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_notifications_repository_firebase.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_users_repository.dart';
import 'package:transcriptapp/src/features/admin/data/repositories/admin_users_repository_firebase.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_courses_services.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_exams_services.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_lessons_services.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_notifications_services.dart';
import 'package:transcriptapp/src/features/admin/data/services/admin_users_services.dart';
import 'package:transcriptapp/src/features/attendances/data/repositories/attendances_repository.dart';
import 'package:transcriptapp/src/features/attendances/data/repositories/attendances_repository_firebase.dart';
import 'package:transcriptapp/src/features/attendances/data/services/attendances_firebase_services.dart';
import 'package:transcriptapp/src/features/auth/data/repositories/auth_repository.dart';
import 'package:transcriptapp/src/features/auth/data/repositories/auth_repository_firebase.dart';
import 'package:transcriptapp/src/features/auth/data/services/auth_firebase_services.dart';
import 'package:transcriptapp/src/features/config/data/repositories/config_repository.dart';
import 'package:transcriptapp/src/features/config/data/repositories/config_repository_local.dart';
import 'package:transcriptapp/src/features/config/data/services/config_cache_services.dart';
import 'package:transcriptapp/src/features/dailypoints/data/repositories/dailypoints_repository.dart';
import 'package:transcriptapp/src/features/dailypoints/data/repositories/dailypoints_repository_firebase.dart';
import 'package:transcriptapp/src/features/dailypoints/data/services/dailypoints_firebase_services.dart';
import 'package:transcriptapp/src/features/notifications/data/repositories/notifications_repository.dart';
import 'package:transcriptapp/src/features/notifications/data/repositories/notifications_repository_firebase.dart';
import 'package:transcriptapp/src/features/notifications/data/services/notifications_firebase_services.dart';
import 'package:transcriptapp/src/features/testes/data/repositories/testes_repository.dart';
import 'package:transcriptapp/src/features/testes/data/repositories/testes_repository_firebase.dart';
import 'package:transcriptapp/src/features/testes/data/services/testes_firebase_services.dart';

import '../shared/datasources/firestore_datasource.dart';
import '../shared/datasources/functions_datasource.dart';
import '../shared/datasources/sharedpref_datasource.dart';
import '../shared/datasources/storage_datasource.dart';
import 'constants.dart';

final getIt = GetIt.instance;

/// Must run after `initFirebase()`.
void setupAppStart() {
  _setup();
  _setupConfig();
  _setupAuth();
  _setupTestes();
  _setupAttendances();
  _setupDailypoints();
  _setupNotifications();
  _setupAdmin();
}

void _setup() {
  getIt.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  getIt.registerSingleton<FirebaseFirestore>(FirebaseFirestore.instance);
  getIt.registerSingleton<FirebaseFunctions>(
    FirebaseFunctions.instanceFor(region: AppConstants.firebaseRegion),
  );
  getIt.registerSingleton<FirebaseStorage>(FirebaseStorage.instance);

  getIt.registerSingleton(SharedPrefDatasource());
  getIt.registerLazySingleton(() => FirestoreDatasource(getIt()));
  getIt.registerLazySingleton(() => FunctionsDatasource(getIt()));
  getIt.registerLazySingleton(() => StorageDatasource(getIt()));
}

void _setupConfig() {
  getIt.registerSingleton(ConfigCacheServices(getIt()));
  getIt.registerSingleton<ConfigRepository>(
    ConfigRepositoryLocal(configCacheServices: getIt()),
  );
}

void _setupAuth() {
  getIt.registerLazySingleton(
    () => AuthFirebaseServices(auth: getIt(), firestore: getIt(), storage: getIt()),
  );
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryFirebase(getIt()));
}

void _setupTestes() {
  getIt.registerLazySingleton(
    () => TestesFirebaseServices(firestore: getIt(), functions: getIt()),
  );
  getIt.registerLazySingleton<TestesRepository>(() => TestesRepositoryFirebase(getIt()));
}

void _setupAttendances() {
  getIt.registerLazySingleton(() => AttendancesFirebaseServices(getIt()));
  getIt.registerLazySingleton<AttendancesRepository>(
    () => AttendancesRepositoryFirebase(getIt()),
  );
}

void _setupDailypoints() {
  getIt.registerLazySingleton(() => DailypointsFirebaseServices(getIt()));
  getIt.registerLazySingleton<DailypointsRepository>(
    () => DailypointsRepositoryFirebase(getIt()),
  );
}

void _setupNotifications() {
  getIt.registerLazySingleton(() => NotificationsFirebaseServices(getIt()));
  getIt.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepositoryFirebase(getIt()),
  );
}

/// Teacher / admin area. Lazy: students never instantiate these.
void _setupAdmin() {
  getIt.registerLazySingleton(() => AdminCoursesServices(getIt()));
  getIt.registerLazySingleton<AdminCoursesRepository>(
    () => AdminCoursesRepositoryFirebase(getIt()),
  );
  getIt.registerLazySingleton(
    () => AdminUsersServices(firestore: getIt(), functions: getIt()),
  );
  getIt.registerLazySingleton<AdminUsersRepository>(
    () => AdminUsersRepositoryFirebase(getIt()),
  );
  getIt.registerLazySingleton(() => AdminLessonsServices(getIt()));
  getIt.registerLazySingleton<AdminLessonsRepository>(
    () => AdminLessonsRepositoryFirebase(getIt()),
  );
  getIt.registerLazySingleton(() => AdminExamsServices(getIt()));
  getIt.registerLazySingleton<AdminExamsRepository>(
    () => AdminExamsRepositoryFirebase(getIt()),
  );
  getIt.registerLazySingleton(() => AdminNotificationsServices(getIt()));
  getIt.registerLazySingleton<AdminNotificationsRepository>(
    () => AdminNotificationsRepositoryFirebase(getIt()),
  );
}
