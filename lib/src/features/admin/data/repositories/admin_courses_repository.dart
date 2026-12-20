import 'package:transcriptapp/src/features/auth/domain/models/course_model.dart';
import 'package:transcriptapp/src/utils/result.dart';

import '../../domain/models/user_account_model.dart';

abstract class AdminCoursesRepository {
  /// Every course (admins only).
  Future<Result<List<CourseModel>>> getAllCourses();

  /// Courses whose `teacherId` is [teacherId].
  Future<Result<List<CourseModel>>> getTeacherCourses(String teacherId);

  /// Admin only. [teacher] may be `null` (no teacher assigned yet).
  Future<Result<String>> createCourse({
    required String name,
    required String room,
    UserAccountModel? teacher,
  });

  /// Updates name and room. When [changeTeacher] is true the teacher fields are
  /// also written from [teacher] (admins only — teachers may only change name/room).
  Future<Result<void>> updateCourse({
    required String id,
    required String name,
    required String room,
    bool changeTeacher = false,
    UserAccountModel? teacher,
  });

  Future<Result<void>> deleteCourse(String id);
}
