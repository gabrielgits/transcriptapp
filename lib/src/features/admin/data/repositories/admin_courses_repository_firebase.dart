import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/user_account_model.dart';
import '../services/admin_courses_services.dart';
import 'admin_courses_repository.dart';
import 'guard.dart';

class AdminCoursesRepositoryFirebase implements AdminCoursesRepository {
  const AdminCoursesRepositoryFirebase(this._services);

  final AdminCoursesServices _services;

  static List<CourseModel> _sorted(List<Map<String, dynamic>> docs) =>
      docs.map(CourseModel.fromJson).toList()..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  static Map<String, dynamic> _teacherFields(UserAccountModel? teacher) => {
        'teacherId': teacher?.id ?? '',
        'teacherName': teacher?.name ?? '',
        'teacherEmail': teacher?.email ?? '',
      };

  @override
  Future<Result<List<CourseModel>>> getAllCourses() => guard(() async => _sorted(await _services.getAllCourses()));

  @override
  Future<Result<List<CourseModel>>> getTeacherCourses(String teacherId) =>
      guard(() async => _sorted(await _services.getTeacherCourses(teacherId)));

  @override
  Future<Result<String>> createCourse({
    required String name,
    required String room,
    UserAccountModel? teacher,
  }) =>
      guard(() => _services.createCourse({
            'name': name.trim(),
            'room': room.trim(),
            ..._teacherFields(teacher),
          }));

  @override
  Future<Result<void>> updateCourse({
    required String id,
    required String name,
    required String room,
    bool changeTeacher = false,
    UserAccountModel? teacher,
  }) =>
      guard(() => _services.updateCourse(id, {
            'name': name.trim(),
            'room': room.trim(),
            if (changeTeacher) ..._teacherFields(teacher),
          }));

  @override
  Future<Result<void>> deleteCourse(String id) => guard(() => _services.deleteCourse(id));
}
