// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_notification_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CourseNotificationModel _$CourseNotificationModelFromJson(
    Map<String, dynamic> json) {
  return _CourseNotificationModel.fromJson(json);
}

/// @nodoc
mixin _$CourseNotificationModel {
  String get id => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  String get courseId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;

  /// 'new' | 'read'
  String get state => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  @NullableTimestampConverter()
  DateTime? get date => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CourseNotificationModelCopyWith<CourseNotificationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseNotificationModelCopyWith<$Res> {
  factory $CourseNotificationModelCopyWith(CourseNotificationModel value,
          $Res Function(CourseNotificationModel) then) =
      _$CourseNotificationModelCopyWithImpl<$Res, CourseNotificationModel>;
  @useResult
  $Res call(
      {String id,
      String studentId,
      String courseId,
      String title,
      String text,
      String state,
      String type,
      @NullableTimestampConverter() DateTime? date});
}

/// @nodoc
class _$CourseNotificationModelCopyWithImpl<$Res,
        $Val extends CourseNotificationModel>
    implements $CourseNotificationModelCopyWith<$Res> {
  _$CourseNotificationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? courseId = null,
    Object? title = null,
    Object? text = null,
    Object? state = null,
    Object? type = null,
    Object? date = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseNotificationModelImplCopyWith<$Res>
    implements $CourseNotificationModelCopyWith<$Res> {
  factory _$$CourseNotificationModelImplCopyWith(
          _$CourseNotificationModelImpl value,
          $Res Function(_$CourseNotificationModelImpl) then) =
      __$$CourseNotificationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String studentId,
      String courseId,
      String title,
      String text,
      String state,
      String type,
      @NullableTimestampConverter() DateTime? date});
}

/// @nodoc
class __$$CourseNotificationModelImplCopyWithImpl<$Res>
    extends _$CourseNotificationModelCopyWithImpl<$Res,
        _$CourseNotificationModelImpl>
    implements _$$CourseNotificationModelImplCopyWith<$Res> {
  __$$CourseNotificationModelImplCopyWithImpl(
      _$CourseNotificationModelImpl _value,
      $Res Function(_$CourseNotificationModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? courseId = null,
    Object? title = null,
    Object? text = null,
    Object? state = null,
    Object? type = null,
    Object? date = freezed,
  }) {
    return _then(_$CourseNotificationModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      courseId: null == courseId
          ? _value.courseId
          : courseId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseNotificationModelImpl extends _CourseNotificationModel
    with DiagnosticableTreeMixin {
  const _$CourseNotificationModelImpl(
      {this.id = '',
      this.studentId = '',
      this.courseId = '',
      this.title = '',
      this.text = '',
      this.state = 'new',
      this.type = '',
      @NullableTimestampConverter() this.date})
      : super._();

  factory _$CourseNotificationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseNotificationModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String studentId;
  @override
  @JsonKey()
  final String courseId;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String text;

  /// 'new' | 'read'
  @override
  @JsonKey()
  final String state;
  @override
  @JsonKey()
  final String type;
  @override
  @NullableTimestampConverter()
  final DateTime? date;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CourseNotificationModel(id: $id, studentId: $studentId, courseId: $courseId, title: $title, text: $text, state: $state, type: $type, date: $date)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CourseNotificationModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('studentId', studentId))
      ..add(DiagnosticsProperty('courseId', courseId))
      ..add(DiagnosticsProperty('title', title))
      ..add(DiagnosticsProperty('text', text))
      ..add(DiagnosticsProperty('state', state))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('date', date));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseNotificationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, studentId, courseId, title, text, state, type, date);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseNotificationModelImplCopyWith<_$CourseNotificationModelImpl>
      get copyWith => __$$CourseNotificationModelImplCopyWithImpl<
          _$CourseNotificationModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseNotificationModelImplToJson(
      this,
    );
  }
}

abstract class _CourseNotificationModel extends CourseNotificationModel {
  const factory _CourseNotificationModel(
          {final String id,
          final String studentId,
          final String courseId,
          final String title,
          final String text,
          final String state,
          final String type,
          @NullableTimestampConverter() final DateTime? date}) =
      _$CourseNotificationModelImpl;
  const _CourseNotificationModel._() : super._();

  factory _CourseNotificationModel.fromJson(Map<String, dynamic> json) =
      _$CourseNotificationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get studentId;
  @override
  String get courseId;
  @override
  String get title;
  @override
  String get text;
  @override

  /// 'new' | 'read'
  String get state;
  @override
  String get type;
  @override
  @NullableTimestampConverter()
  DateTime? get date;
  @override
  @JsonKey(ignore: true)
  _$$CourseNotificationModelImplCopyWith<_$CourseNotificationModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
