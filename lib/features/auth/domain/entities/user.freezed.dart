// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AuthProvider _$AuthProviderFromJson(Map<String, dynamic> json) {
  return _AuthProvider.fromJson(json);
}

/// @nodoc
mixin _$AuthProvider {
  String get provider => throw _privateConstructorUsedError;
  String get providerId => throw _privateConstructorUsedError;

  /// Serializes this AuthProvider to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthProviderCopyWith<AuthProvider> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthProviderCopyWith<$Res> {
  factory $AuthProviderCopyWith(
    AuthProvider value,
    $Res Function(AuthProvider) then,
  ) = _$AuthProviderCopyWithImpl<$Res, AuthProvider>;
  @useResult
  $Res call({String provider, String providerId});
}

/// @nodoc
class _$AuthProviderCopyWithImpl<$Res, $Val extends AuthProvider>
    implements $AuthProviderCopyWith<$Res> {
  _$AuthProviderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? provider = null, Object? providerId = null}) {
    return _then(
      _value.copyWith(
            provider: null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                      as String,
            providerId: null == providerId
                ? _value.providerId
                : providerId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuthProviderImplCopyWith<$Res>
    implements $AuthProviderCopyWith<$Res> {
  factory _$$AuthProviderImplCopyWith(
    _$AuthProviderImpl value,
    $Res Function(_$AuthProviderImpl) then,
  ) = __$$AuthProviderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String provider, String providerId});
}

/// @nodoc
class __$$AuthProviderImplCopyWithImpl<$Res>
    extends _$AuthProviderCopyWithImpl<$Res, _$AuthProviderImpl>
    implements _$$AuthProviderImplCopyWith<$Res> {
  __$$AuthProviderImplCopyWithImpl(
    _$AuthProviderImpl _value,
    $Res Function(_$AuthProviderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? provider = null, Object? providerId = null}) {
    return _then(
      _$AuthProviderImpl(
        provider: null == provider
            ? _value.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as String,
        providerId: null == providerId
            ? _value.providerId
            : providerId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthProviderImpl implements _AuthProvider {
  const _$AuthProviderImpl({required this.provider, required this.providerId});

  factory _$AuthProviderImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthProviderImplFromJson(json);

  @override
  final String provider;
  @override
  final String providerId;

  @override
  String toString() {
    return 'AuthProvider(provider: $provider, providerId: $providerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthProviderImpl &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.providerId, providerId) ||
                other.providerId == providerId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, provider, providerId);

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthProviderImplCopyWith<_$AuthProviderImpl> get copyWith =>
      __$$AuthProviderImplCopyWithImpl<_$AuthProviderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthProviderImplToJson(this);
  }
}

abstract class _AuthProvider implements AuthProvider {
  const factory _AuthProvider({
    required final String provider,
    required final String providerId,
  }) = _$AuthProviderImpl;

  factory _AuthProvider.fromJson(Map<String, dynamic> json) =
      _$AuthProviderImpl.fromJson;

  @override
  String get provider;
  @override
  String get providerId;

  /// Create a copy of AuthProvider
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthProviderImplCopyWith<_$AuthProviderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MemberSocial _$MemberSocialFromJson(Map<String, dynamic> json) {
  return _MemberSocial.fromJson(json);
}

/// @nodoc
mixin _$MemberSocial {
  String get platform => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  /// Serializes this MemberSocial to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MemberSocial
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MemberSocialCopyWith<MemberSocial> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberSocialCopyWith<$Res> {
  factory $MemberSocialCopyWith(
    MemberSocial value,
    $Res Function(MemberSocial) then,
  ) = _$MemberSocialCopyWithImpl<$Res, MemberSocial>;
  @useResult
  $Res call({String platform, String url});
}

/// @nodoc
class _$MemberSocialCopyWithImpl<$Res, $Val extends MemberSocial>
    implements $MemberSocialCopyWith<$Res> {
  _$MemberSocialCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MemberSocial
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? platform = null, Object? url = null}) {
    return _then(
      _value.copyWith(
            platform: null == platform
                ? _value.platform
                : platform // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MemberSocialImplCopyWith<$Res>
    implements $MemberSocialCopyWith<$Res> {
  factory _$$MemberSocialImplCopyWith(
    _$MemberSocialImpl value,
    $Res Function(_$MemberSocialImpl) then,
  ) = __$$MemberSocialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String platform, String url});
}

/// @nodoc
class __$$MemberSocialImplCopyWithImpl<$Res>
    extends _$MemberSocialCopyWithImpl<$Res, _$MemberSocialImpl>
    implements _$$MemberSocialImplCopyWith<$Res> {
  __$$MemberSocialImplCopyWithImpl(
    _$MemberSocialImpl _value,
    $Res Function(_$MemberSocialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MemberSocial
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? platform = null, Object? url = null}) {
    return _then(
      _$MemberSocialImpl(
        platform: null == platform
            ? _value.platform
            : platform // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MemberSocialImpl implements _MemberSocial {
  const _$MemberSocialImpl({required this.platform, required this.url});

  factory _$MemberSocialImpl.fromJson(Map<String, dynamic> json) =>
      _$$MemberSocialImplFromJson(json);

  @override
  final String platform;
  @override
  final String url;

  @override
  String toString() {
    return 'MemberSocial(platform: $platform, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MemberSocialImpl &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, platform, url);

  /// Create a copy of MemberSocial
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MemberSocialImplCopyWith<_$MemberSocialImpl> get copyWith =>
      __$$MemberSocialImplCopyWithImpl<_$MemberSocialImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MemberSocialImplToJson(this);
  }
}

abstract class _MemberSocial implements MemberSocial {
  const factory _MemberSocial({
    required final String platform,
    required final String url,
  }) = _$MemberSocialImpl;

  factory _MemberSocial.fromJson(Map<String, dynamic> json) =
      _$MemberSocialImpl.fromJson;

  @override
  String get platform;
  @override
  String get url;

  /// Create a copy of MemberSocial
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MemberSocialImplCopyWith<_$MemberSocialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  List<AuthProvider> get auths => throw _privateConstructorUsedError;
  String get buccDepartment => throw _privateConstructorUsedError;
  String get buccDesignation => throw _privateConstructorUsedError;
  String? get personalEmail => throw _privateConstructorUsedError;
  String? get contactNumber => throw _privateConstructorUsedError;
  String? get joinedBracu => throw _privateConstructorUsedError;
  String? get bracuDepartment => throw _privateConstructorUsedError;
  String? get profileImage => throw _privateConstructorUsedError;
  String? get rfid => throw _privateConstructorUsedError;
  DateTime? get birthDate => throw _privateConstructorUsedError;
  String? get bloodGroup => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  String? get emergencyContact => throw _privateConstructorUsedError;
  String? get joinedBucc => throw _privateConstructorUsedError;
  String? get lastPromotion => throw _privateConstructorUsedError;
  String? get memberStatus => throw _privateConstructorUsedError;
  List<String>? get memberSkills => throw _privateConstructorUsedError;
  List<MemberSocial>? get memberSocials => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    String name,
    String studentId,
    String email,
    List<AuthProvider> auths,
    String buccDepartment,
    String buccDesignation,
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
  });
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? studentId = null,
    Object? email = null,
    Object? auths = null,
    Object? buccDepartment = null,
    Object? buccDesignation = null,
    Object? personalEmail = freezed,
    Object? contactNumber = freezed,
    Object? joinedBracu = freezed,
    Object? bracuDepartment = freezed,
    Object? profileImage = freezed,
    Object? rfid = freezed,
    Object? birthDate = freezed,
    Object? bloodGroup = freezed,
    Object? gender = freezed,
    Object? emergencyContact = freezed,
    Object? joinedBucc = freezed,
    Object? lastPromotion = freezed,
    Object? memberStatus = freezed,
    Object? memberSkills = freezed,
    Object? memberSocials = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            studentId: null == studentId
                ? _value.studentId
                : studentId // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            auths: null == auths
                ? _value.auths
                : auths // ignore: cast_nullable_to_non_nullable
                      as List<AuthProvider>,
            buccDepartment: null == buccDepartment
                ? _value.buccDepartment
                : buccDepartment // ignore: cast_nullable_to_non_nullable
                      as String,
            buccDesignation: null == buccDesignation
                ? _value.buccDesignation
                : buccDesignation // ignore: cast_nullable_to_non_nullable
                      as String,
            personalEmail: freezed == personalEmail
                ? _value.personalEmail
                : personalEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            contactNumber: freezed == contactNumber
                ? _value.contactNumber
                : contactNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            joinedBracu: freezed == joinedBracu
                ? _value.joinedBracu
                : joinedBracu // ignore: cast_nullable_to_non_nullable
                      as String?,
            bracuDepartment: freezed == bracuDepartment
                ? _value.bracuDepartment
                : bracuDepartment // ignore: cast_nullable_to_non_nullable
                      as String?,
            profileImage: freezed == profileImage
                ? _value.profileImage
                : profileImage // ignore: cast_nullable_to_non_nullable
                      as String?,
            rfid: freezed == rfid
                ? _value.rfid
                : rfid // ignore: cast_nullable_to_non_nullable
                      as String?,
            birthDate: freezed == birthDate
                ? _value.birthDate
                : birthDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            bloodGroup: freezed == bloodGroup
                ? _value.bloodGroup
                : bloodGroup // ignore: cast_nullable_to_non_nullable
                      as String?,
            gender: freezed == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                      as String?,
            emergencyContact: freezed == emergencyContact
                ? _value.emergencyContact
                : emergencyContact // ignore: cast_nullable_to_non_nullable
                      as String?,
            joinedBucc: freezed == joinedBucc
                ? _value.joinedBucc
                : joinedBucc // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastPromotion: freezed == lastPromotion
                ? _value.lastPromotion
                : lastPromotion // ignore: cast_nullable_to_non_nullable
                      as String?,
            memberStatus: freezed == memberStatus
                ? _value.memberStatus
                : memberStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            memberSkills: freezed == memberSkills
                ? _value.memberSkills
                : memberSkills // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            memberSocials: freezed == memberSocials
                ? _value.memberSocials
                : memberSocials // ignore: cast_nullable_to_non_nullable
                      as List<MemberSocial>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
    _$UserImpl value,
    $Res Function(_$UserImpl) then,
  ) = __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String id,
    String name,
    String studentId,
    String email,
    List<AuthProvider> auths,
    String buccDepartment,
    String buccDesignation,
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
  });
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
    : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? studentId = null,
    Object? email = null,
    Object? auths = null,
    Object? buccDepartment = null,
    Object? buccDesignation = null,
    Object? personalEmail = freezed,
    Object? contactNumber = freezed,
    Object? joinedBracu = freezed,
    Object? bracuDepartment = freezed,
    Object? profileImage = freezed,
    Object? rfid = freezed,
    Object? birthDate = freezed,
    Object? bloodGroup = freezed,
    Object? gender = freezed,
    Object? emergencyContact = freezed,
    Object? joinedBucc = freezed,
    Object? lastPromotion = freezed,
    Object? memberStatus = freezed,
    Object? memberSkills = freezed,
    Object? memberSocials = freezed,
  }) {
    return _then(
      _$UserImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        studentId: null == studentId
            ? _value.studentId
            : studentId // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        auths: null == auths
            ? _value._auths
            : auths // ignore: cast_nullable_to_non_nullable
                  as List<AuthProvider>,
        buccDepartment: null == buccDepartment
            ? _value.buccDepartment
            : buccDepartment // ignore: cast_nullable_to_non_nullable
                  as String,
        buccDesignation: null == buccDesignation
            ? _value.buccDesignation
            : buccDesignation // ignore: cast_nullable_to_non_nullable
                  as String,
        personalEmail: freezed == personalEmail
            ? _value.personalEmail
            : personalEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        contactNumber: freezed == contactNumber
            ? _value.contactNumber
            : contactNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        joinedBracu: freezed == joinedBracu
            ? _value.joinedBracu
            : joinedBracu // ignore: cast_nullable_to_non_nullable
                  as String?,
        bracuDepartment: freezed == bracuDepartment
            ? _value.bracuDepartment
            : bracuDepartment // ignore: cast_nullable_to_non_nullable
                  as String?,
        profileImage: freezed == profileImage
            ? _value.profileImage
            : profileImage // ignore: cast_nullable_to_non_nullable
                  as String?,
        rfid: freezed == rfid
            ? _value.rfid
            : rfid // ignore: cast_nullable_to_non_nullable
                  as String?,
        birthDate: freezed == birthDate
            ? _value.birthDate
            : birthDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        bloodGroup: freezed == bloodGroup
            ? _value.bloodGroup
            : bloodGroup // ignore: cast_nullable_to_non_nullable
                  as String?,
        gender: freezed == gender
            ? _value.gender
            : gender // ignore: cast_nullable_to_non_nullable
                  as String?,
        emergencyContact: freezed == emergencyContact
            ? _value.emergencyContact
            : emergencyContact // ignore: cast_nullable_to_non_nullable
                  as String?,
        joinedBucc: freezed == joinedBucc
            ? _value.joinedBucc
            : joinedBucc // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastPromotion: freezed == lastPromotion
            ? _value.lastPromotion
            : lastPromotion // ignore: cast_nullable_to_non_nullable
                  as String?,
        memberStatus: freezed == memberStatus
            ? _value.memberStatus
            : memberStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        memberSkills: freezed == memberSkills
            ? _value._memberSkills
            : memberSkills // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        memberSocials: freezed == memberSocials
            ? _value._memberSocials
            : memberSocials // ignore: cast_nullable_to_non_nullable
                  as List<MemberSocial>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl({
    @JsonKey(name: '_id') required this.id,
    required this.name,
    required this.studentId,
    required this.email,
    required final List<AuthProvider> auths,
    required this.buccDepartment,
    required this.buccDesignation,
    this.personalEmail,
    this.contactNumber,
    this.joinedBracu,
    this.bracuDepartment,
    this.profileImage,
    this.rfid,
    this.birthDate,
    this.bloodGroup,
    this.gender,
    this.emergencyContact,
    this.joinedBucc,
    this.lastPromotion,
    this.memberStatus,
    final List<String>? memberSkills,
    final List<MemberSocial>? memberSocials,
  }) : _auths = auths,
       _memberSkills = memberSkills,
       _memberSocials = memberSocials;

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String name;
  @override
  final String studentId;
  @override
  final String email;
  final List<AuthProvider> _auths;
  @override
  List<AuthProvider> get auths {
    if (_auths is EqualUnmodifiableListView) return _auths;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_auths);
  }

  @override
  final String buccDepartment;
  @override
  final String buccDesignation;
  @override
  final String? personalEmail;
  @override
  final String? contactNumber;
  @override
  final String? joinedBracu;
  @override
  final String? bracuDepartment;
  @override
  final String? profileImage;
  @override
  final String? rfid;
  @override
  final DateTime? birthDate;
  @override
  final String? bloodGroup;
  @override
  final String? gender;
  @override
  final String? emergencyContact;
  @override
  final String? joinedBucc;
  @override
  final String? lastPromotion;
  @override
  final String? memberStatus;
  final List<String>? _memberSkills;
  @override
  List<String>? get memberSkills {
    final value = _memberSkills;
    if (value == null) return null;
    if (_memberSkills is EqualUnmodifiableListView) return _memberSkills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<MemberSocial>? _memberSocials;
  @override
  List<MemberSocial>? get memberSocials {
    final value = _memberSocials;
    if (value == null) return null;
    if (_memberSocials is EqualUnmodifiableListView) return _memberSocials;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, studentId: $studentId, email: $email, auths: $auths, buccDepartment: $buccDepartment, buccDesignation: $buccDesignation, personalEmail: $personalEmail, contactNumber: $contactNumber, joinedBracu: $joinedBracu, bracuDepartment: $bracuDepartment, profileImage: $profileImage, rfid: $rfid, birthDate: $birthDate, bloodGroup: $bloodGroup, gender: $gender, emergencyContact: $emergencyContact, joinedBucc: $joinedBucc, lastPromotion: $lastPromotion, memberStatus: $memberStatus, memberSkills: $memberSkills, memberSocials: $memberSocials)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality().equals(other._auths, _auths) &&
            (identical(other.buccDepartment, buccDepartment) ||
                other.buccDepartment == buccDepartment) &&
            (identical(other.buccDesignation, buccDesignation) ||
                other.buccDesignation == buccDesignation) &&
            (identical(other.personalEmail, personalEmail) ||
                other.personalEmail == personalEmail) &&
            (identical(other.contactNumber, contactNumber) ||
                other.contactNumber == contactNumber) &&
            (identical(other.joinedBracu, joinedBracu) ||
                other.joinedBracu == joinedBracu) &&
            (identical(other.bracuDepartment, bracuDepartment) ||
                other.bracuDepartment == bracuDepartment) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.rfid, rfid) || other.rfid == rfid) &&
            (identical(other.birthDate, birthDate) ||
                other.birthDate == birthDate) &&
            (identical(other.bloodGroup, bloodGroup) ||
                other.bloodGroup == bloodGroup) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.emergencyContact, emergencyContact) ||
                other.emergencyContact == emergencyContact) &&
            (identical(other.joinedBucc, joinedBucc) ||
                other.joinedBucc == joinedBucc) &&
            (identical(other.lastPromotion, lastPromotion) ||
                other.lastPromotion == lastPromotion) &&
            (identical(other.memberStatus, memberStatus) ||
                other.memberStatus == memberStatus) &&
            const DeepCollectionEquality().equals(
              other._memberSkills,
              _memberSkills,
            ) &&
            const DeepCollectionEquality().equals(
              other._memberSocials,
              _memberSocials,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    name,
    studentId,
    email,
    const DeepCollectionEquality().hash(_auths),
    buccDepartment,
    buccDesignation,
    personalEmail,
    contactNumber,
    joinedBracu,
    bracuDepartment,
    profileImage,
    rfid,
    birthDate,
    bloodGroup,
    gender,
    emergencyContact,
    joinedBucc,
    lastPromotion,
    memberStatus,
    const DeepCollectionEquality().hash(_memberSkills),
    const DeepCollectionEquality().hash(_memberSocials),
  ]);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(this);
  }
}

abstract class _User implements User {
  const factory _User({
    @JsonKey(name: '_id') required final String id,
    required final String name,
    required final String studentId,
    required final String email,
    required final List<AuthProvider> auths,
    required final String buccDepartment,
    required final String buccDesignation,
    final String? personalEmail,
    final String? contactNumber,
    final String? joinedBracu,
    final String? bracuDepartment,
    final String? profileImage,
    final String? rfid,
    final DateTime? birthDate,
    final String? bloodGroup,
    final String? gender,
    final String? emergencyContact,
    final String? joinedBucc,
    final String? lastPromotion,
    final String? memberStatus,
    final List<String>? memberSkills,
    final List<MemberSocial>? memberSocials,
  }) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  String get name;
  @override
  String get studentId;
  @override
  String get email;
  @override
  List<AuthProvider> get auths;
  @override
  String get buccDepartment;
  @override
  String get buccDesignation;
  @override
  String? get personalEmail;
  @override
  String? get contactNumber;
  @override
  String? get joinedBracu;
  @override
  String? get bracuDepartment;
  @override
  String? get profileImage;
  @override
  String? get rfid;
  @override
  DateTime? get birthDate;
  @override
  String? get bloodGroup;
  @override
  String? get gender;
  @override
  String? get emergencyContact;
  @override
  String? get joinedBucc;
  @override
  String? get lastPromotion;
  @override
  String? get memberStatus;
  @override
  List<String>? get memberSkills;
  @override
  List<MemberSocial>? get memberSocials;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
