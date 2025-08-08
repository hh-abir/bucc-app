// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Course _$CourseFromJson(Map<String, dynamic> json) {
  return _Course.fromJson(json);
}

/// @nodoc
mixin _$Course {
  int? get sectionId => throw _privateConstructorUsedError;
  int? get courseId => throw _privateConstructorUsedError;
  String get sectionName => throw _privateConstructorUsedError;
  int? get courseCredit => throw _privateConstructorUsedError;
  String get courseCode => throw _privateConstructorUsedError;
  String? get sectionType => throw _privateConstructorUsedError;
  int? get capacity => throw _privateConstructorUsedError;
  int? get consumedSeat => throw _privateConstructorUsedError;
  String? get faculties => throw _privateConstructorUsedError;
  String? get roomName => throw _privateConstructorUsedError;
  String? get labRoomName => throw _privateConstructorUsedError;
  SectionSchedule? get sectionSchedule => throw _privateConstructorUsedError;
  List<ClassSchedule>? get labSchedules => throw _privateConstructorUsedError;

  /// Serializes this Course to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CourseCopyWith<Course> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseCopyWith<$Res> {
  factory $CourseCopyWith(Course value, $Res Function(Course) then) =
      _$CourseCopyWithImpl<$Res, Course>;
  @useResult
  $Res call({
    int? sectionId,
    int? courseId,
    String sectionName,
    int? courseCredit,
    String courseCode,
    String? sectionType,
    int? capacity,
    int? consumedSeat,
    String? faculties,
    String? roomName,
    String? labRoomName,
    SectionSchedule? sectionSchedule,
    List<ClassSchedule>? labSchedules,
  });

  $SectionScheduleCopyWith<$Res>? get sectionSchedule;
}

/// @nodoc
class _$CourseCopyWithImpl<$Res, $Val extends Course>
    implements $CourseCopyWith<$Res> {
  _$CourseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sectionId = freezed,
    Object? courseId = freezed,
    Object? sectionName = null,
    Object? courseCredit = freezed,
    Object? courseCode = null,
    Object? sectionType = freezed,
    Object? capacity = freezed,
    Object? consumedSeat = freezed,
    Object? faculties = freezed,
    Object? roomName = freezed,
    Object? labRoomName = freezed,
    Object? sectionSchedule = freezed,
    Object? labSchedules = freezed,
  }) {
    return _then(
      _value.copyWith(
            sectionId: freezed == sectionId
                ? _value.sectionId
                : sectionId // ignore: cast_nullable_to_non_nullable
                      as int?,
            courseId: freezed == courseId
                ? _value.courseId
                : courseId // ignore: cast_nullable_to_non_nullable
                      as int?,
            sectionName: null == sectionName
                ? _value.sectionName
                : sectionName // ignore: cast_nullable_to_non_nullable
                      as String,
            courseCredit: freezed == courseCredit
                ? _value.courseCredit
                : courseCredit // ignore: cast_nullable_to_non_nullable
                      as int?,
            courseCode: null == courseCode
                ? _value.courseCode
                : courseCode // ignore: cast_nullable_to_non_nullable
                      as String,
            sectionType: freezed == sectionType
                ? _value.sectionType
                : sectionType // ignore: cast_nullable_to_non_nullable
                      as String?,
            capacity: freezed == capacity
                ? _value.capacity
                : capacity // ignore: cast_nullable_to_non_nullable
                      as int?,
            consumedSeat: freezed == consumedSeat
                ? _value.consumedSeat
                : consumedSeat // ignore: cast_nullable_to_non_nullable
                      as int?,
            faculties: freezed == faculties
                ? _value.faculties
                : faculties // ignore: cast_nullable_to_non_nullable
                      as String?,
            roomName: freezed == roomName
                ? _value.roomName
                : roomName // ignore: cast_nullable_to_non_nullable
                      as String?,
            labRoomName: freezed == labRoomName
                ? _value.labRoomName
                : labRoomName // ignore: cast_nullable_to_non_nullable
                      as String?,
            sectionSchedule: freezed == sectionSchedule
                ? _value.sectionSchedule
                : sectionSchedule // ignore: cast_nullable_to_non_nullable
                      as SectionSchedule?,
            labSchedules: freezed == labSchedules
                ? _value.labSchedules
                : labSchedules // ignore: cast_nullable_to_non_nullable
                      as List<ClassSchedule>?,
          )
          as $Val,
    );
  }

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SectionScheduleCopyWith<$Res>? get sectionSchedule {
    if (_value.sectionSchedule == null) {
      return null;
    }

    return $SectionScheduleCopyWith<$Res>(_value.sectionSchedule!, (value) {
      return _then(_value.copyWith(sectionSchedule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CourseImplCopyWith<$Res> implements $CourseCopyWith<$Res> {
  factory _$$CourseImplCopyWith(
    _$CourseImpl value,
    $Res Function(_$CourseImpl) then,
  ) = __$$CourseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? sectionId,
    int? courseId,
    String sectionName,
    int? courseCredit,
    String courseCode,
    String? sectionType,
    int? capacity,
    int? consumedSeat,
    String? faculties,
    String? roomName,
    String? labRoomName,
    SectionSchedule? sectionSchedule,
    List<ClassSchedule>? labSchedules,
  });

  @override
  $SectionScheduleCopyWith<$Res>? get sectionSchedule;
}

/// @nodoc
class __$$CourseImplCopyWithImpl<$Res>
    extends _$CourseCopyWithImpl<$Res, _$CourseImpl>
    implements _$$CourseImplCopyWith<$Res> {
  __$$CourseImplCopyWithImpl(
    _$CourseImpl _value,
    $Res Function(_$CourseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sectionId = freezed,
    Object? courseId = freezed,
    Object? sectionName = null,
    Object? courseCredit = freezed,
    Object? courseCode = null,
    Object? sectionType = freezed,
    Object? capacity = freezed,
    Object? consumedSeat = freezed,
    Object? faculties = freezed,
    Object? roomName = freezed,
    Object? labRoomName = freezed,
    Object? sectionSchedule = freezed,
    Object? labSchedules = freezed,
  }) {
    return _then(
      _$CourseImpl(
        sectionId: freezed == sectionId
            ? _value.sectionId
            : sectionId // ignore: cast_nullable_to_non_nullable
                  as int?,
        courseId: freezed == courseId
            ? _value.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as int?,
        sectionName: null == sectionName
            ? _value.sectionName
            : sectionName // ignore: cast_nullable_to_non_nullable
                  as String,
        courseCredit: freezed == courseCredit
            ? _value.courseCredit
            : courseCredit // ignore: cast_nullable_to_non_nullable
                  as int?,
        courseCode: null == courseCode
            ? _value.courseCode
            : courseCode // ignore: cast_nullable_to_non_nullable
                  as String,
        sectionType: freezed == sectionType
            ? _value.sectionType
            : sectionType // ignore: cast_nullable_to_non_nullable
                  as String?,
        capacity: freezed == capacity
            ? _value.capacity
            : capacity // ignore: cast_nullable_to_non_nullable
                  as int?,
        consumedSeat: freezed == consumedSeat
            ? _value.consumedSeat
            : consumedSeat // ignore: cast_nullable_to_non_nullable
                  as int?,
        faculties: freezed == faculties
            ? _value.faculties
            : faculties // ignore: cast_nullable_to_non_nullable
                  as String?,
        roomName: freezed == roomName
            ? _value.roomName
            : roomName // ignore: cast_nullable_to_non_nullable
                  as String?,
        labRoomName: freezed == labRoomName
            ? _value.labRoomName
            : labRoomName // ignore: cast_nullable_to_non_nullable
                  as String?,
        sectionSchedule: freezed == sectionSchedule
            ? _value.sectionSchedule
            : sectionSchedule // ignore: cast_nullable_to_non_nullable
                  as SectionSchedule?,
        labSchedules: freezed == labSchedules
            ? _value._labSchedules
            : labSchedules // ignore: cast_nullable_to_non_nullable
                  as List<ClassSchedule>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseImpl implements _Course {
  const _$CourseImpl({
    this.sectionId,
    this.courseId,
    required this.sectionName,
    this.courseCredit,
    required this.courseCode,
    this.sectionType,
    this.capacity,
    this.consumedSeat,
    this.faculties,
    this.roomName,
    this.labRoomName,
    this.sectionSchedule,
    final List<ClassSchedule>? labSchedules,
  }) : _labSchedules = labSchedules;

  factory _$CourseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseImplFromJson(json);

  @override
  final int? sectionId;
  @override
  final int? courseId;
  @override
  final String sectionName;
  @override
  final int? courseCredit;
  @override
  final String courseCode;
  @override
  final String? sectionType;
  @override
  final int? capacity;
  @override
  final int? consumedSeat;
  @override
  final String? faculties;
  @override
  final String? roomName;
  @override
  final String? labRoomName;
  @override
  final SectionSchedule? sectionSchedule;
  final List<ClassSchedule>? _labSchedules;
  @override
  List<ClassSchedule>? get labSchedules {
    final value = _labSchedules;
    if (value == null) return null;
    if (_labSchedules is EqualUnmodifiableListView) return _labSchedules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'Course(sectionId: $sectionId, courseId: $courseId, sectionName: $sectionName, courseCredit: $courseCredit, courseCode: $courseCode, sectionType: $sectionType, capacity: $capacity, consumedSeat: $consumedSeat, faculties: $faculties, roomName: $roomName, labRoomName: $labRoomName, sectionSchedule: $sectionSchedule, labSchedules: $labSchedules)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseImpl &&
            (identical(other.sectionId, sectionId) ||
                other.sectionId == sectionId) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.sectionName, sectionName) ||
                other.sectionName == sectionName) &&
            (identical(other.courseCredit, courseCredit) ||
                other.courseCredit == courseCredit) &&
            (identical(other.courseCode, courseCode) ||
                other.courseCode == courseCode) &&
            (identical(other.sectionType, sectionType) ||
                other.sectionType == sectionType) &&
            (identical(other.capacity, capacity) ||
                other.capacity == capacity) &&
            (identical(other.consumedSeat, consumedSeat) ||
                other.consumedSeat == consumedSeat) &&
            (identical(other.faculties, faculties) ||
                other.faculties == faculties) &&
            (identical(other.roomName, roomName) ||
                other.roomName == roomName) &&
            (identical(other.labRoomName, labRoomName) ||
                other.labRoomName == labRoomName) &&
            (identical(other.sectionSchedule, sectionSchedule) ||
                other.sectionSchedule == sectionSchedule) &&
            const DeepCollectionEquality().equals(
              other._labSchedules,
              _labSchedules,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sectionId,
    courseId,
    sectionName,
    courseCredit,
    courseCode,
    sectionType,
    capacity,
    consumedSeat,
    faculties,
    roomName,
    labRoomName,
    sectionSchedule,
    const DeepCollectionEquality().hash(_labSchedules),
  );

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseImplCopyWith<_$CourseImpl> get copyWith =>
      __$$CourseImplCopyWithImpl<_$CourseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseImplToJson(this);
  }
}

abstract class _Course implements Course {
  const factory _Course({
    final int? sectionId,
    final int? courseId,
    required final String sectionName,
    final int? courseCredit,
    required final String courseCode,
    final String? sectionType,
    final int? capacity,
    final int? consumedSeat,
    final String? faculties,
    final String? roomName,
    final String? labRoomName,
    final SectionSchedule? sectionSchedule,
    final List<ClassSchedule>? labSchedules,
  }) = _$CourseImpl;

  factory _Course.fromJson(Map<String, dynamic> json) = _$CourseImpl.fromJson;

  @override
  int? get sectionId;
  @override
  int? get courseId;
  @override
  String get sectionName;
  @override
  int? get courseCredit;
  @override
  String get courseCode;
  @override
  String? get sectionType;
  @override
  int? get capacity;
  @override
  int? get consumedSeat;
  @override
  String? get faculties;
  @override
  String? get roomName;
  @override
  String? get labRoomName;
  @override
  SectionSchedule? get sectionSchedule;
  @override
  List<ClassSchedule>? get labSchedules;

  /// Create a copy of Course
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CourseImplCopyWith<_$CourseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SectionSchedule _$SectionScheduleFromJson(Map<String, dynamic> json) {
  return _SectionSchedule.fromJson(json);
}

/// @nodoc
mixin _$SectionSchedule {
  String? get finalExamDate => throw _privateConstructorUsedError;
  String? get finalExamStartTime => throw _privateConstructorUsedError;
  String? get finalExamEndTime => throw _privateConstructorUsedError;
  String? get midExamDate => throw _privateConstructorUsedError;
  String? get midExamStartTime => throw _privateConstructorUsedError;
  String? get midExamEndTime => throw _privateConstructorUsedError;
  List<ClassSchedule>? get classSchedules => throw _privateConstructorUsedError;

  /// Serializes this SectionSchedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SectionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SectionScheduleCopyWith<SectionSchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SectionScheduleCopyWith<$Res> {
  factory $SectionScheduleCopyWith(
    SectionSchedule value,
    $Res Function(SectionSchedule) then,
  ) = _$SectionScheduleCopyWithImpl<$Res, SectionSchedule>;
  @useResult
  $Res call({
    String? finalExamDate,
    String? finalExamStartTime,
    String? finalExamEndTime,
    String? midExamDate,
    String? midExamStartTime,
    String? midExamEndTime,
    List<ClassSchedule>? classSchedules,
  });
}

/// @nodoc
class _$SectionScheduleCopyWithImpl<$Res, $Val extends SectionSchedule>
    implements $SectionScheduleCopyWith<$Res> {
  _$SectionScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SectionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? finalExamDate = freezed,
    Object? finalExamStartTime = freezed,
    Object? finalExamEndTime = freezed,
    Object? midExamDate = freezed,
    Object? midExamStartTime = freezed,
    Object? midExamEndTime = freezed,
    Object? classSchedules = freezed,
  }) {
    return _then(
      _value.copyWith(
            finalExamDate: freezed == finalExamDate
                ? _value.finalExamDate
                : finalExamDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            finalExamStartTime: freezed == finalExamStartTime
                ? _value.finalExamStartTime
                : finalExamStartTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            finalExamEndTime: freezed == finalExamEndTime
                ? _value.finalExamEndTime
                : finalExamEndTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            midExamDate: freezed == midExamDate
                ? _value.midExamDate
                : midExamDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            midExamStartTime: freezed == midExamStartTime
                ? _value.midExamStartTime
                : midExamStartTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            midExamEndTime: freezed == midExamEndTime
                ? _value.midExamEndTime
                : midExamEndTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            classSchedules: freezed == classSchedules
                ? _value.classSchedules
                : classSchedules // ignore: cast_nullable_to_non_nullable
                      as List<ClassSchedule>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SectionScheduleImplCopyWith<$Res>
    implements $SectionScheduleCopyWith<$Res> {
  factory _$$SectionScheduleImplCopyWith(
    _$SectionScheduleImpl value,
    $Res Function(_$SectionScheduleImpl) then,
  ) = __$$SectionScheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? finalExamDate,
    String? finalExamStartTime,
    String? finalExamEndTime,
    String? midExamDate,
    String? midExamStartTime,
    String? midExamEndTime,
    List<ClassSchedule>? classSchedules,
  });
}

/// @nodoc
class __$$SectionScheduleImplCopyWithImpl<$Res>
    extends _$SectionScheduleCopyWithImpl<$Res, _$SectionScheduleImpl>
    implements _$$SectionScheduleImplCopyWith<$Res> {
  __$$SectionScheduleImplCopyWithImpl(
    _$SectionScheduleImpl _value,
    $Res Function(_$SectionScheduleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SectionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? finalExamDate = freezed,
    Object? finalExamStartTime = freezed,
    Object? finalExamEndTime = freezed,
    Object? midExamDate = freezed,
    Object? midExamStartTime = freezed,
    Object? midExamEndTime = freezed,
    Object? classSchedules = freezed,
  }) {
    return _then(
      _$SectionScheduleImpl(
        finalExamDate: freezed == finalExamDate
            ? _value.finalExamDate
            : finalExamDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        finalExamStartTime: freezed == finalExamStartTime
            ? _value.finalExamStartTime
            : finalExamStartTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        finalExamEndTime: freezed == finalExamEndTime
            ? _value.finalExamEndTime
            : finalExamEndTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        midExamDate: freezed == midExamDate
            ? _value.midExamDate
            : midExamDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        midExamStartTime: freezed == midExamStartTime
            ? _value.midExamStartTime
            : midExamStartTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        midExamEndTime: freezed == midExamEndTime
            ? _value.midExamEndTime
            : midExamEndTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        classSchedules: freezed == classSchedules
            ? _value._classSchedules
            : classSchedules // ignore: cast_nullable_to_non_nullable
                  as List<ClassSchedule>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SectionScheduleImpl implements _SectionSchedule {
  const _$SectionScheduleImpl({
    this.finalExamDate,
    this.finalExamStartTime,
    this.finalExamEndTime,
    this.midExamDate,
    this.midExamStartTime,
    this.midExamEndTime,
    final List<ClassSchedule>? classSchedules,
  }) : _classSchedules = classSchedules;

  factory _$SectionScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$SectionScheduleImplFromJson(json);

  @override
  final String? finalExamDate;
  @override
  final String? finalExamStartTime;
  @override
  final String? finalExamEndTime;
  @override
  final String? midExamDate;
  @override
  final String? midExamStartTime;
  @override
  final String? midExamEndTime;
  final List<ClassSchedule>? _classSchedules;
  @override
  List<ClassSchedule>? get classSchedules {
    final value = _classSchedules;
    if (value == null) return null;
    if (_classSchedules is EqualUnmodifiableListView) return _classSchedules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'SectionSchedule(finalExamDate: $finalExamDate, finalExamStartTime: $finalExamStartTime, finalExamEndTime: $finalExamEndTime, midExamDate: $midExamDate, midExamStartTime: $midExamStartTime, midExamEndTime: $midExamEndTime, classSchedules: $classSchedules)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SectionScheduleImpl &&
            (identical(other.finalExamDate, finalExamDate) ||
                other.finalExamDate == finalExamDate) &&
            (identical(other.finalExamStartTime, finalExamStartTime) ||
                other.finalExamStartTime == finalExamStartTime) &&
            (identical(other.finalExamEndTime, finalExamEndTime) ||
                other.finalExamEndTime == finalExamEndTime) &&
            (identical(other.midExamDate, midExamDate) ||
                other.midExamDate == midExamDate) &&
            (identical(other.midExamStartTime, midExamStartTime) ||
                other.midExamStartTime == midExamStartTime) &&
            (identical(other.midExamEndTime, midExamEndTime) ||
                other.midExamEndTime == midExamEndTime) &&
            const DeepCollectionEquality().equals(
              other._classSchedules,
              _classSchedules,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    finalExamDate,
    finalExamStartTime,
    finalExamEndTime,
    midExamDate,
    midExamStartTime,
    midExamEndTime,
    const DeepCollectionEquality().hash(_classSchedules),
  );

  /// Create a copy of SectionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SectionScheduleImplCopyWith<_$SectionScheduleImpl> get copyWith =>
      __$$SectionScheduleImplCopyWithImpl<_$SectionScheduleImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SectionScheduleImplToJson(this);
  }
}

abstract class _SectionSchedule implements SectionSchedule {
  const factory _SectionSchedule({
    final String? finalExamDate,
    final String? finalExamStartTime,
    final String? finalExamEndTime,
    final String? midExamDate,
    final String? midExamStartTime,
    final String? midExamEndTime,
    final List<ClassSchedule>? classSchedules,
  }) = _$SectionScheduleImpl;

  factory _SectionSchedule.fromJson(Map<String, dynamic> json) =
      _$SectionScheduleImpl.fromJson;

  @override
  String? get finalExamDate;
  @override
  String? get finalExamStartTime;
  @override
  String? get finalExamEndTime;
  @override
  String? get midExamDate;
  @override
  String? get midExamStartTime;
  @override
  String? get midExamEndTime;
  @override
  List<ClassSchedule>? get classSchedules;

  /// Create a copy of SectionSchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SectionScheduleImplCopyWith<_$SectionScheduleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ClassSchedule _$ClassScheduleFromJson(Map<String, dynamic> json) {
  return _ClassSchedule.fromJson(json);
}

/// @nodoc
mixin _$ClassSchedule {
  String? get startTime => throw _privateConstructorUsedError;
  String? get endTime => throw _privateConstructorUsedError;
  String? get day => throw _privateConstructorUsedError;

  /// Serializes this ClassSchedule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ClassSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClassScheduleCopyWith<ClassSchedule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClassScheduleCopyWith<$Res> {
  factory $ClassScheduleCopyWith(
    ClassSchedule value,
    $Res Function(ClassSchedule) then,
  ) = _$ClassScheduleCopyWithImpl<$Res, ClassSchedule>;
  @useResult
  $Res call({String? startTime, String? endTime, String? day});
}

/// @nodoc
class _$ClassScheduleCopyWithImpl<$Res, $Val extends ClassSchedule>
    implements $ClassScheduleCopyWith<$Res> {
  _$ClassScheduleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ClassSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? day = freezed,
  }) {
    return _then(
      _value.copyWith(
            startTime: freezed == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            endTime: freezed == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as String?,
            day: freezed == day
                ? _value.day
                : day // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ClassScheduleImplCopyWith<$Res>
    implements $ClassScheduleCopyWith<$Res> {
  factory _$$ClassScheduleImplCopyWith(
    _$ClassScheduleImpl value,
    $Res Function(_$ClassScheduleImpl) then,
  ) = __$$ClassScheduleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? startTime, String? endTime, String? day});
}

/// @nodoc
class __$$ClassScheduleImplCopyWithImpl<$Res>
    extends _$ClassScheduleCopyWithImpl<$Res, _$ClassScheduleImpl>
    implements _$$ClassScheduleImplCopyWith<$Res> {
  __$$ClassScheduleImplCopyWithImpl(
    _$ClassScheduleImpl _value,
    $Res Function(_$ClassScheduleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ClassSchedule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? day = freezed,
  }) {
    return _then(
      _$ClassScheduleImpl(
        startTime: freezed == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        endTime: freezed == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as String?,
        day: freezed == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ClassScheduleImpl implements _ClassSchedule {
  const _$ClassScheduleImpl({this.startTime, this.endTime, this.day});

  factory _$ClassScheduleImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClassScheduleImplFromJson(json);

  @override
  final String? startTime;
  @override
  final String? endTime;
  @override
  final String? day;

  @override
  String toString() {
    return 'ClassSchedule(startTime: $startTime, endTime: $endTime, day: $day)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClassScheduleImpl &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.day, day) || other.day == day));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startTime, endTime, day);

  /// Create a copy of ClassSchedule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClassScheduleImplCopyWith<_$ClassScheduleImpl> get copyWith =>
      __$$ClassScheduleImplCopyWithImpl<_$ClassScheduleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClassScheduleImplToJson(this);
  }
}

abstract class _ClassSchedule implements ClassSchedule {
  const factory _ClassSchedule({
    final String? startTime,
    final String? endTime,
    final String? day,
  }) = _$ClassScheduleImpl;

  factory _ClassSchedule.fromJson(Map<String, dynamic> json) =
      _$ClassScheduleImpl.fromJson;

  @override
  String? get startTime;
  @override
  String? get endTime;
  @override
  String? get day;

  /// Create a copy of ClassSchedule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClassScheduleImplCopyWith<_$ClassScheduleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
