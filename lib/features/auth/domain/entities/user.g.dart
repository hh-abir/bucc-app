// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthProviderImpl _$$AuthProviderImplFromJson(Map<String, dynamic> json) =>
    _$AuthProviderImpl(
      provider: json['provider'] as String,
      providerId: json['providerId'] as String,
    );

Map<String, dynamic> _$$AuthProviderImplToJson(_$AuthProviderImpl instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'providerId': instance.providerId,
    };

_$MemberSocialImpl _$$MemberSocialImplFromJson(Map<String, dynamic> json) =>
    _$MemberSocialImpl(
      platform: json['platform'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$$MemberSocialImplToJson(_$MemberSocialImpl instance) =>
    <String, dynamic>{'platform': instance.platform, 'url': instance.url};

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  id: json['_id'] as String,
  name: json['name'] as String,
  studentId: json['studentId'] as String,
  email: json['email'] as String,
  auths: (json['auths'] as List<dynamic>)
      .map((e) => AuthProvider.fromJson(e as Map<String, dynamic>))
      .toList(),
  buccDepartment: json['buccDepartment'] as String,
  buccDesignation: json['buccDesignation'] as String,
  personalEmail: json['personalEmail'] as String?,
  contactNumber: json['contactNumber'] as String?,
  joinedBracu: json['joinedBracu'] as String?,
  bracuDepartment: json['bracuDepartment'] as String?,
  profileImage: json['profileImage'] as String?,
  rfid: json['rfid'] as String?,
  birthDate: json['birthDate'] == null
      ? null
      : DateTime.parse(json['birthDate'] as String),
  bloodGroup: json['bloodGroup'] as String?,
  gender: json['gender'] as String?,
  emergencyContact: json['emergencyContact'] as String?,
  joinedBucc: json['joinedBucc'] as String?,
  lastPromotion: json['lastPromotion'] as String?,
  memberStatus: json['memberStatus'] as String?,
  memberSkills: (json['memberSkills'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  memberSocials: (json['memberSocials'] as List<dynamic>?)
      ?.map((e) => MemberSocial.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'studentId': instance.studentId,
      'email': instance.email,
      'auths': instance.auths,
      'buccDepartment': instance.buccDepartment,
      'buccDesignation': instance.buccDesignation,
      'personalEmail': instance.personalEmail,
      'contactNumber': instance.contactNumber,
      'joinedBracu': instance.joinedBracu,
      'bracuDepartment': instance.bracuDepartment,
      'profileImage': instance.profileImage,
      'rfid': instance.rfid,
      'birthDate': instance.birthDate?.toIso8601String(),
      'bloodGroup': instance.bloodGroup,
      'gender': instance.gender,
      'emergencyContact': instance.emergencyContact,
      'joinedBucc': instance.joinedBucc,
      'lastPromotion': instance.lastPromotion,
      'memberStatus': instance.memberStatus,
      'memberSkills': instance.memberSkills,
      'memberSocials': instance.memberSocials,
    };
