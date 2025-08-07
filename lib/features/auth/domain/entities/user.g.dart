// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  id: json['_id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  studentId: json['studentId'] as String,
  buccDepartment: json['buccDepartment'] as String,
  buccDesignation: json['buccDesignation'] as String,
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'studentId': instance.studentId,
      'buccDepartment': instance.buccDepartment,
      'buccDesignation': instance.buccDesignation,
    };
