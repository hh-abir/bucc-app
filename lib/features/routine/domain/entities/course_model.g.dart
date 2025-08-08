// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CourseImpl _$$CourseImplFromJson(Map<String, dynamic> json) => _$CourseImpl(
  sectionId: (json['sectionId'] as num?)?.toInt(),
  courseId: (json['courseId'] as num?)?.toInt(),
  sectionName: json['sectionName'] as String,
  courseCredit: (json['courseCredit'] as num?)?.toInt(),
  courseCode: json['courseCode'] as String,
  sectionType: json['sectionType'] as String?,
  capacity: (json['capacity'] as num?)?.toInt(),
  consumedSeat: (json['consumedSeat'] as num?)?.toInt(),
  faculties: json['faculties'] as String?,
  roomName: json['roomName'] as String?,
  labRoomName: json['labRoomName'] as String?,
  sectionSchedule: json['sectionSchedule'] == null
      ? null
      : SectionSchedule.fromJson(
          json['sectionSchedule'] as Map<String, dynamic>,
        ),
  labSchedules: (json['labSchedules'] as List<dynamic>?)
      ?.map((e) => ClassSchedule.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$CourseImplToJson(_$CourseImpl instance) =>
    <String, dynamic>{
      'sectionId': instance.sectionId,
      'courseId': instance.courseId,
      'sectionName': instance.sectionName,
      'courseCredit': instance.courseCredit,
      'courseCode': instance.courseCode,
      'sectionType': instance.sectionType,
      'capacity': instance.capacity,
      'consumedSeat': instance.consumedSeat,
      'faculties': instance.faculties,
      'roomName': instance.roomName,
      'labRoomName': instance.labRoomName,
      'sectionSchedule': instance.sectionSchedule,
      'labSchedules': instance.labSchedules,
    };

_$SectionScheduleImpl _$$SectionScheduleImplFromJson(
  Map<String, dynamic> json,
) => _$SectionScheduleImpl(
  finalExamDate: json['finalExamDate'] as String?,
  finalExamStartTime: json['finalExamStartTime'] as String?,
  finalExamEndTime: json['finalExamEndTime'] as String?,
  midExamDate: json['midExamDate'] as String?,
  midExamStartTime: json['midExamStartTime'] as String?,
  midExamEndTime: json['midExamEndTime'] as String?,
  classSchedules: (json['classSchedules'] as List<dynamic>?)
      ?.map((e) => ClassSchedule.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$SectionScheduleImplToJson(
  _$SectionScheduleImpl instance,
) => <String, dynamic>{
  'finalExamDate': instance.finalExamDate,
  'finalExamStartTime': instance.finalExamStartTime,
  'finalExamEndTime': instance.finalExamEndTime,
  'midExamDate': instance.midExamDate,
  'midExamStartTime': instance.midExamStartTime,
  'midExamEndTime': instance.midExamEndTime,
  'classSchedules': instance.classSchedules,
};

_$ClassScheduleImpl _$$ClassScheduleImplFromJson(Map<String, dynamic> json) =>
    _$ClassScheduleImpl(
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      day: json['day'] as String?,
    );

Map<String, dynamic> _$$ClassScheduleImplToJson(_$ClassScheduleImpl instance) =>
    <String, dynamic>{
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'day': instance.day,
    };
