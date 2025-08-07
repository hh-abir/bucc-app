import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class AuthProvider with _$AuthProvider {
  const factory AuthProvider({
    required String provider,
    required String providerId,
  }) = _AuthProvider;

  factory AuthProvider.fromJson(Map<String, dynamic> json) => _$AuthProviderFromJson(json);
}

@freezed
class MemberSocial with _$MemberSocial {
  const factory MemberSocial({
    required String platform,
    required String url,
  }) = _MemberSocial;

  factory MemberSocial.fromJson(Map<String, dynamic> json) => _$MemberSocialFromJson(json);
}


@freezed
class User with _$User {
  const factory User({
    @JsonKey(name: '_id') required String id,
    required String name,
    required String studentId,
    required String email,
    required List<AuthProvider> auths,
    required String buccDepartment,
    required String buccDesignation,
    String? personalEmail,
    String? contactNumber,
    String? joinedBracu,
    String? bracuDepartment,
    String? profileImage,
    String? rfid,
    DateTime? birthDate,
    String? bloodGroup,
    String? gender,
    String? emergencyContact,
    String? joinedBucc,
    String? lastPromotion,
    String? memberStatus,
    List<String>? memberSkills,
    List<MemberSocial>? memberSocials,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}