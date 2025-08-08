import 'package:freezed_annotation/freezed_annotation.dart';

part 'course_model.freezed.dart';
part 'course_model.g.dart';

@freezed
class Course with _$Course {
  const factory Course({
    int? sectionId,
    int? courseId,
    required String sectionName,
    int? courseCredit,
    required String courseCode,
    String? sectionType,
    int? capacity,
    int? consumedSeat,
    String? faculties,
    String? roomName,
    String? labRoomName,
    SectionSchedule? sectionSchedule,
    List<ClassSchedule>? labSchedules,
  }) = _Course;

  factory Course.fromJson(Map<String, dynamic> json) => _$CourseFromJson(json);
}

@freezed
class SectionSchedule with _$SectionSchedule {
  const factory SectionSchedule({
    String? finalExamDate,
    String? finalExamStartTime,
    String? finalExamEndTime,
    String? midExamDate,
    String? midExamStartTime,
    String? midExamEndTime,
    List<ClassSchedule>? classSchedules,
  }) = _SectionSchedule;

  factory SectionSchedule.fromJson(Map<String, dynamic> json) =>
      _$SectionScheduleFromJson(json);
}

@freezed
class ClassSchedule with _$ClassSchedule {
  const factory ClassSchedule({
    String? startTime,
    String? endTime,
    String? day,
  }) = _ClassSchedule;

  factory ClassSchedule.fromJson(Map<String, dynamic> json) =>
      _$ClassScheduleFromJson(json);
}
