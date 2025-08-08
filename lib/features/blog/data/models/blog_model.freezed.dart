// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blog_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Blog _$BlogFromJson(Map<String, dynamic> json) {
  return _Blog.fromJson(json);
}

/// @nodoc
mixin _$Blog {
  Author get author => throw _privateConstructorUsedError;
  @JsonKey(name: '_id')
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get featuredImage => throw _privateConstructorUsedError;
  List<Content> get content => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  DateTime get createdDate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime get lastUpdate => throw _privateConstructorUsedError;

  /// Serializes this Blog to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Blog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BlogCopyWith<Blog> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BlogCopyWith<$Res> {
  factory $BlogCopyWith(Blog value, $Res Function(Blog) then) =
      _$BlogCopyWithImpl<$Res, Blog>;
  @useResult
  $Res call({
    Author author,
    @JsonKey(name: '_id') String id,
    String title,
    String description,
    String featuredImage,
    List<Content> content,
    String? category,
    List<String> tags,
    DateTime createdDate,
    String status,
    DateTime lastUpdate,
  });

  $AuthorCopyWith<$Res> get author;
}

/// @nodoc
class _$BlogCopyWithImpl<$Res, $Val extends Blog>
    implements $BlogCopyWith<$Res> {
  _$BlogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Blog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? author = null,
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? featuredImage = null,
    Object? content = null,
    Object? category = freezed,
    Object? tags = null,
    Object? createdDate = null,
    Object? status = null,
    Object? lastUpdate = null,
  }) {
    return _then(
      _value.copyWith(
            author: null == author
                ? _value.author
                : author // ignore: cast_nullable_to_non_nullable
                      as Author,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            featuredImage: null == featuredImage
                ? _value.featuredImage
                : featuredImage // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as List<Content>,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            createdDate: null == createdDate
                ? _value.createdDate
                : createdDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            lastUpdate: null == lastUpdate
                ? _value.lastUpdate
                : lastUpdate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }

  /// Create a copy of Blog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthorCopyWith<$Res> get author {
    return $AuthorCopyWith<$Res>(_value.author, (value) {
      return _then(_value.copyWith(author: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BlogImplCopyWith<$Res> implements $BlogCopyWith<$Res> {
  factory _$$BlogImplCopyWith(
    _$BlogImpl value,
    $Res Function(_$BlogImpl) then,
  ) = __$$BlogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Author author,
    @JsonKey(name: '_id') String id,
    String title,
    String description,
    String featuredImage,
    List<Content> content,
    String? category,
    List<String> tags,
    DateTime createdDate,
    String status,
    DateTime lastUpdate,
  });

  @override
  $AuthorCopyWith<$Res> get author;
}

/// @nodoc
class __$$BlogImplCopyWithImpl<$Res>
    extends _$BlogCopyWithImpl<$Res, _$BlogImpl>
    implements _$$BlogImplCopyWith<$Res> {
  __$$BlogImplCopyWithImpl(_$BlogImpl _value, $Res Function(_$BlogImpl) _then)
    : super(_value, _then);

  /// Create a copy of Blog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? author = null,
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? featuredImage = null,
    Object? content = null,
    Object? category = freezed,
    Object? tags = null,
    Object? createdDate = null,
    Object? status = null,
    Object? lastUpdate = null,
  }) {
    return _then(
      _$BlogImpl(
        author: null == author
            ? _value.author
            : author // ignore: cast_nullable_to_non_nullable
                  as Author,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        featuredImage: null == featuredImage
            ? _value.featuredImage
            : featuredImage // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value._content
            : content // ignore: cast_nullable_to_non_nullable
                  as List<Content>,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        createdDate: null == createdDate
            ? _value.createdDate
            : createdDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        lastUpdate: null == lastUpdate
            ? _value.lastUpdate
            : lastUpdate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BlogImpl implements _Blog {
  const _$BlogImpl({
    required this.author,
    @JsonKey(name: '_id') required this.id,
    required this.title,
    required this.description,
    required this.featuredImage,
    required final List<Content> content,
    this.category,
    final List<String> tags = const [],
    required this.createdDate,
    this.status = "draft",
    required this.lastUpdate,
  }) : _content = content,
       _tags = tags;

  factory _$BlogImpl.fromJson(Map<String, dynamic> json) =>
      _$$BlogImplFromJson(json);

  @override
  final Author author;
  @override
  @JsonKey(name: '_id')
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String featuredImage;
  final List<Content> _content;
  @override
  List<Content> get content {
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_content);
  }

  @override
  final String? category;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final DateTime createdDate;
  @override
  @JsonKey()
  final String status;
  @override
  final DateTime lastUpdate;

  @override
  String toString() {
    return 'Blog(author: $author, id: $id, title: $title, description: $description, featuredImage: $featuredImage, content: $content, category: $category, tags: $tags, createdDate: $createdDate, status: $status, lastUpdate: $lastUpdate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BlogImpl &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.featuredImage, featuredImage) ||
                other.featuredImage == featuredImage) &&
            const DeepCollectionEquality().equals(other._content, _content) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.createdDate, createdDate) ||
                other.createdDate == createdDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastUpdate, lastUpdate) ||
                other.lastUpdate == lastUpdate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    author,
    id,
    title,
    description,
    featuredImage,
    const DeepCollectionEquality().hash(_content),
    category,
    const DeepCollectionEquality().hash(_tags),
    createdDate,
    status,
    lastUpdate,
  );

  /// Create a copy of Blog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BlogImplCopyWith<_$BlogImpl> get copyWith =>
      __$$BlogImplCopyWithImpl<_$BlogImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BlogImplToJson(this);
  }
}

abstract class _Blog implements Blog {
  const factory _Blog({
    required final Author author,
    @JsonKey(name: '_id') required final String id,
    required final String title,
    required final String description,
    required final String featuredImage,
    required final List<Content> content,
    final String? category,
    final List<String> tags,
    required final DateTime createdDate,
    final String status,
    required final DateTime lastUpdate,
  }) = _$BlogImpl;

  factory _Blog.fromJson(Map<String, dynamic> json) = _$BlogImpl.fromJson;

  @override
  Author get author;
  @override
  @JsonKey(name: '_id')
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get featuredImage;
  @override
  List<Content> get content;
  @override
  String? get category;
  @override
  List<String> get tags;
  @override
  DateTime get createdDate;
  @override
  String get status;
  @override
  DateTime get lastUpdate;

  /// Create a copy of Blog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BlogImplCopyWith<_$BlogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Author _$AuthorFromJson(Map<String, dynamic> json) {
  return _Author.fromJson(json);
}

/// @nodoc
mixin _$Author {
  String? get authorId => throw _privateConstructorUsedError;
  String? get authorName => throw _privateConstructorUsedError;
  String? get authorEmail => throw _privateConstructorUsedError;
  String? get authorDesignation => throw _privateConstructorUsedError;
  String? get authorDepartment => throw _privateConstructorUsedError;

  /// Serializes this Author to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Author
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthorCopyWith<Author> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthorCopyWith<$Res> {
  factory $AuthorCopyWith(Author value, $Res Function(Author) then) =
      _$AuthorCopyWithImpl<$Res, Author>;
  @useResult
  $Res call({
    String? authorId,
    String? authorName,
    String? authorEmail,
    String? authorDesignation,
    String? authorDepartment,
  });
}

/// @nodoc
class _$AuthorCopyWithImpl<$Res, $Val extends Author>
    implements $AuthorCopyWith<$Res> {
  _$AuthorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Author
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? authorId = freezed,
    Object? authorName = freezed,
    Object? authorEmail = freezed,
    Object? authorDesignation = freezed,
    Object? authorDepartment = freezed,
  }) {
    return _then(
      _value.copyWith(
            authorId: freezed == authorId
                ? _value.authorId
                : authorId // ignore: cast_nullable_to_non_nullable
                      as String?,
            authorName: freezed == authorName
                ? _value.authorName
                : authorName // ignore: cast_nullable_to_non_nullable
                      as String?,
            authorEmail: freezed == authorEmail
                ? _value.authorEmail
                : authorEmail // ignore: cast_nullable_to_non_nullable
                      as String?,
            authorDesignation: freezed == authorDesignation
                ? _value.authorDesignation
                : authorDesignation // ignore: cast_nullable_to_non_nullable
                      as String?,
            authorDepartment: freezed == authorDepartment
                ? _value.authorDepartment
                : authorDepartment // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AuthorImplCopyWith<$Res> implements $AuthorCopyWith<$Res> {
  factory _$$AuthorImplCopyWith(
    _$AuthorImpl value,
    $Res Function(_$AuthorImpl) then,
  ) = __$$AuthorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? authorId,
    String? authorName,
    String? authorEmail,
    String? authorDesignation,
    String? authorDepartment,
  });
}

/// @nodoc
class __$$AuthorImplCopyWithImpl<$Res>
    extends _$AuthorCopyWithImpl<$Res, _$AuthorImpl>
    implements _$$AuthorImplCopyWith<$Res> {
  __$$AuthorImplCopyWithImpl(
    _$AuthorImpl _value,
    $Res Function(_$AuthorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Author
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? authorId = freezed,
    Object? authorName = freezed,
    Object? authorEmail = freezed,
    Object? authorDesignation = freezed,
    Object? authorDepartment = freezed,
  }) {
    return _then(
      _$AuthorImpl(
        authorId: freezed == authorId
            ? _value.authorId
            : authorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorName: freezed == authorName
            ? _value.authorName
            : authorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorEmail: freezed == authorEmail
            ? _value.authorEmail
            : authorEmail // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorDesignation: freezed == authorDesignation
            ? _value.authorDesignation
            : authorDesignation // ignore: cast_nullable_to_non_nullable
                  as String?,
        authorDepartment: freezed == authorDepartment
            ? _value.authorDepartment
            : authorDepartment // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthorImpl implements _Author {
  const _$AuthorImpl({
    this.authorId,
    this.authorName,
    this.authorEmail,
    this.authorDesignation,
    this.authorDepartment,
  });

  factory _$AuthorImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthorImplFromJson(json);

  @override
  final String? authorId;
  @override
  final String? authorName;
  @override
  final String? authorEmail;
  @override
  final String? authorDesignation;
  @override
  final String? authorDepartment;

  @override
  String toString() {
    return 'Author(authorId: $authorId, authorName: $authorName, authorEmail: $authorEmail, authorDesignation: $authorDesignation, authorDepartment: $authorDepartment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthorImpl &&
            (identical(other.authorId, authorId) ||
                other.authorId == authorId) &&
            (identical(other.authorName, authorName) ||
                other.authorName == authorName) &&
            (identical(other.authorEmail, authorEmail) ||
                other.authorEmail == authorEmail) &&
            (identical(other.authorDesignation, authorDesignation) ||
                other.authorDesignation == authorDesignation) &&
            (identical(other.authorDepartment, authorDepartment) ||
                other.authorDepartment == authorDepartment));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    authorId,
    authorName,
    authorEmail,
    authorDesignation,
    authorDepartment,
  );

  /// Create a copy of Author
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthorImplCopyWith<_$AuthorImpl> get copyWith =>
      __$$AuthorImplCopyWithImpl<_$AuthorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthorImplToJson(this);
  }
}

abstract class _Author implements Author {
  const factory _Author({
    final String? authorId,
    final String? authorName,
    final String? authorEmail,
    final String? authorDesignation,
    final String? authorDepartment,
  }) = _$AuthorImpl;

  factory _Author.fromJson(Map<String, dynamic> json) = _$AuthorImpl.fromJson;

  @override
  String? get authorId;
  @override
  String? get authorName;
  @override
  String? get authorEmail;
  @override
  String? get authorDesignation;
  @override
  String? get authorDepartment;

  /// Create a copy of Author
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthorImplCopyWith<_$AuthorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Content _$ContentFromJson(Map<String, dynamic> json) {
  return _Content.fromJson(json);
}

/// @nodoc
mixin _$Content {
  String get type => throw _privateConstructorUsedError;
  List<ContentItem>? get content => throw _privateConstructorUsedError;
  ContentAttributes? get attrs => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;

  /// Serializes this Content to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Content
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContentCopyWith<Content> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentCopyWith<$Res> {
  factory $ContentCopyWith(Content value, $Res Function(Content) then) =
      _$ContentCopyWithImpl<$Res, Content>;
  @useResult
  $Res call({
    String type,
    List<ContentItem>? content,
    ContentAttributes? attrs,
    String? text,
  });

  $ContentAttributesCopyWith<$Res>? get attrs;
}

/// @nodoc
class _$ContentCopyWithImpl<$Res, $Val extends Content>
    implements $ContentCopyWith<$Res> {
  _$ContentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Content
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? content = freezed,
    Object? attrs = freezed,
    Object? text = freezed,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            content: freezed == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as List<ContentItem>?,
            attrs: freezed == attrs
                ? _value.attrs
                : attrs // ignore: cast_nullable_to_non_nullable
                      as ContentAttributes?,
            text: freezed == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of Content
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContentAttributesCopyWith<$Res>? get attrs {
    if (_value.attrs == null) {
      return null;
    }

    return $ContentAttributesCopyWith<$Res>(_value.attrs!, (value) {
      return _then(_value.copyWith(attrs: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ContentImplCopyWith<$Res> implements $ContentCopyWith<$Res> {
  factory _$$ContentImplCopyWith(
    _$ContentImpl value,
    $Res Function(_$ContentImpl) then,
  ) = __$$ContentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String type,
    List<ContentItem>? content,
    ContentAttributes? attrs,
    String? text,
  });

  @override
  $ContentAttributesCopyWith<$Res>? get attrs;
}

/// @nodoc
class __$$ContentImplCopyWithImpl<$Res>
    extends _$ContentCopyWithImpl<$Res, _$ContentImpl>
    implements _$$ContentImplCopyWith<$Res> {
  __$$ContentImplCopyWithImpl(
    _$ContentImpl _value,
    $Res Function(_$ContentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Content
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? content = freezed,
    Object? attrs = freezed,
    Object? text = freezed,
  }) {
    return _then(
      _$ContentImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        content: freezed == content
            ? _value._content
            : content // ignore: cast_nullable_to_non_nullable
                  as List<ContentItem>?,
        attrs: freezed == attrs
            ? _value.attrs
            : attrs // ignore: cast_nullable_to_non_nullable
                  as ContentAttributes?,
        text: freezed == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentImpl implements _Content {
  const _$ContentImpl({
    required this.type,
    final List<ContentItem>? content,
    this.attrs,
    this.text,
  }) : _content = content;

  factory _$ContentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentImplFromJson(json);

  @override
  final String type;
  final List<ContentItem>? _content;
  @override
  List<ContentItem>? get content {
    final value = _content;
    if (value == null) return null;
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final ContentAttributes? attrs;
  @override
  final String? text;

  @override
  String toString() {
    return 'Content(type: $type, content: $content, attrs: $attrs, text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentImpl &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._content, _content) &&
            (identical(other.attrs, attrs) || other.attrs == attrs) &&
            (identical(other.text, text) || other.text == text));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    const DeepCollectionEquality().hash(_content),
    attrs,
    text,
  );

  /// Create a copy of Content
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      __$$ContentImplCopyWithImpl<_$ContentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContentImplToJson(this);
  }
}

abstract class _Content implements Content {
  const factory _Content({
    required final String type,
    final List<ContentItem>? content,
    final ContentAttributes? attrs,
    final String? text,
  }) = _$ContentImpl;

  factory _Content.fromJson(Map<String, dynamic> json) = _$ContentImpl.fromJson;

  @override
  String get type;
  @override
  List<ContentItem>? get content;
  @override
  ContentAttributes? get attrs;
  @override
  String? get text;

  /// Create a copy of Content
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContentImplCopyWith<_$ContentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ContentItem _$ContentItemFromJson(Map<String, dynamic> json) {
  return _ContentItem.fromJson(json);
}

/// @nodoc
mixin _$ContentItem {
  String get type => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;
  List<ContentMark>? get marks => throw _privateConstructorUsedError;
  String? get href => throw _privateConstructorUsedError;
  List<Content>? get content => throw _privateConstructorUsedError;

  /// Serializes this ContentItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ContentItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContentItemCopyWith<ContentItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentItemCopyWith<$Res> {
  factory $ContentItemCopyWith(
    ContentItem value,
    $Res Function(ContentItem) then,
  ) = _$ContentItemCopyWithImpl<$Res, ContentItem>;
  @useResult
  $Res call({
    String type,
    String? text,
    List<ContentMark>? marks,
    String? href,
    List<Content>? content,
  });
}

/// @nodoc
class _$ContentItemCopyWithImpl<$Res, $Val extends ContentItem>
    implements $ContentItemCopyWith<$Res> {
  _$ContentItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? text = freezed,
    Object? marks = freezed,
    Object? href = freezed,
    Object? content = freezed,
  }) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            text: freezed == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String?,
            marks: freezed == marks
                ? _value.marks
                : marks // ignore: cast_nullable_to_non_nullable
                      as List<ContentMark>?,
            href: freezed == href
                ? _value.href
                : href // ignore: cast_nullable_to_non_nullable
                      as String?,
            content: freezed == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as List<Content>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ContentItemImplCopyWith<$Res>
    implements $ContentItemCopyWith<$Res> {
  factory _$$ContentItemImplCopyWith(
    _$ContentItemImpl value,
    $Res Function(_$ContentItemImpl) then,
  ) = __$$ContentItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String type,
    String? text,
    List<ContentMark>? marks,
    String? href,
    List<Content>? content,
  });
}

/// @nodoc
class __$$ContentItemImplCopyWithImpl<$Res>
    extends _$ContentItemCopyWithImpl<$Res, _$ContentItemImpl>
    implements _$$ContentItemImplCopyWith<$Res> {
  __$$ContentItemImplCopyWithImpl(
    _$ContentItemImpl _value,
    $Res Function(_$ContentItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? text = freezed,
    Object? marks = freezed,
    Object? href = freezed,
    Object? content = freezed,
  }) {
    return _then(
      _$ContentItemImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        text: freezed == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        marks: freezed == marks
            ? _value._marks
            : marks // ignore: cast_nullable_to_non_nullable
                  as List<ContentMark>?,
        href: freezed == href
            ? _value.href
            : href // ignore: cast_nullable_to_non_nullable
                  as String?,
        content: freezed == content
            ? _value._content
            : content // ignore: cast_nullable_to_non_nullable
                  as List<Content>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentItemImpl implements _ContentItem {
  const _$ContentItemImpl({
    required this.type,
    this.text,
    final List<ContentMark>? marks,
    this.href,
    final List<Content>? content,
  }) : _marks = marks,
       _content = content;

  factory _$ContentItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentItemImplFromJson(json);

  @override
  final String type;
  @override
  final String? text;
  final List<ContentMark>? _marks;
  @override
  List<ContentMark>? get marks {
    final value = _marks;
    if (value == null) return null;
    if (_marks is EqualUnmodifiableListView) return _marks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? href;
  final List<Content>? _content;
  @override
  List<Content>? get content {
    final value = _content;
    if (value == null) return null;
    if (_content is EqualUnmodifiableListView) return _content;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ContentItem(type: $type, text: $text, marks: $marks, href: $href, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentItemImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.text, text) || other.text == text) &&
            const DeepCollectionEquality().equals(other._marks, _marks) &&
            (identical(other.href, href) || other.href == href) &&
            const DeepCollectionEquality().equals(other._content, _content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    text,
    const DeepCollectionEquality().hash(_marks),
    href,
    const DeepCollectionEquality().hash(_content),
  );

  /// Create a copy of ContentItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentItemImplCopyWith<_$ContentItemImpl> get copyWith =>
      __$$ContentItemImplCopyWithImpl<_$ContentItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContentItemImplToJson(this);
  }
}

abstract class _ContentItem implements ContentItem {
  const factory _ContentItem({
    required final String type,
    final String? text,
    final List<ContentMark>? marks,
    final String? href,
    final List<Content>? content,
  }) = _$ContentItemImpl;

  factory _ContentItem.fromJson(Map<String, dynamic> json) =
      _$ContentItemImpl.fromJson;

  @override
  String get type;
  @override
  String? get text;
  @override
  List<ContentMark>? get marks;
  @override
  String? get href;
  @override
  List<Content>? get content;

  /// Create a copy of ContentItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContentItemImplCopyWith<_$ContentItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ContentAttributes _$ContentAttributesFromJson(Map<String, dynamic> json) {
  return _ContentAttributes.fromJson(json);
}

/// @nodoc
mixin _$ContentAttributes {
  int? get level => throw _privateConstructorUsedError;
  String? get src => throw _privateConstructorUsedError;
  String? get alt => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  double? get width => throw _privateConstructorUsedError;
  double? get height => throw _privateConstructorUsedError;
  int? get start => throw _privateConstructorUsedError;

  /// Serializes this ContentAttributes to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ContentAttributes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContentAttributesCopyWith<ContentAttributes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentAttributesCopyWith<$Res> {
  factory $ContentAttributesCopyWith(
    ContentAttributes value,
    $Res Function(ContentAttributes) then,
  ) = _$ContentAttributesCopyWithImpl<$Res, ContentAttributes>;
  @useResult
  $Res call({
    int? level,
    String? src,
    String? alt,
    String? title,
    double? width,
    double? height,
    int? start,
  });
}

/// @nodoc
class _$ContentAttributesCopyWithImpl<$Res, $Val extends ContentAttributes>
    implements $ContentAttributesCopyWith<$Res> {
  _$ContentAttributesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentAttributes
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? level = freezed,
    Object? src = freezed,
    Object? alt = freezed,
    Object? title = freezed,
    Object? width = freezed,
    Object? height = freezed,
    Object? start = freezed,
  }) {
    return _then(
      _value.copyWith(
            level: freezed == level
                ? _value.level
                : level // ignore: cast_nullable_to_non_nullable
                      as int?,
            src: freezed == src
                ? _value.src
                : src // ignore: cast_nullable_to_non_nullable
                      as String?,
            alt: freezed == alt
                ? _value.alt
                : alt // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            width: freezed == width
                ? _value.width
                : width // ignore: cast_nullable_to_non_nullable
                      as double?,
            height: freezed == height
                ? _value.height
                : height // ignore: cast_nullable_to_non_nullable
                      as double?,
            start: freezed == start
                ? _value.start
                : start // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ContentAttributesImplCopyWith<$Res>
    implements $ContentAttributesCopyWith<$Res> {
  factory _$$ContentAttributesImplCopyWith(
    _$ContentAttributesImpl value,
    $Res Function(_$ContentAttributesImpl) then,
  ) = __$$ContentAttributesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? level,
    String? src,
    String? alt,
    String? title,
    double? width,
    double? height,
    int? start,
  });
}

/// @nodoc
class __$$ContentAttributesImplCopyWithImpl<$Res>
    extends _$ContentAttributesCopyWithImpl<$Res, _$ContentAttributesImpl>
    implements _$$ContentAttributesImplCopyWith<$Res> {
  __$$ContentAttributesImplCopyWithImpl(
    _$ContentAttributesImpl _value,
    $Res Function(_$ContentAttributesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentAttributes
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? level = freezed,
    Object? src = freezed,
    Object? alt = freezed,
    Object? title = freezed,
    Object? width = freezed,
    Object? height = freezed,
    Object? start = freezed,
  }) {
    return _then(
      _$ContentAttributesImpl(
        level: freezed == level
            ? _value.level
            : level // ignore: cast_nullable_to_non_nullable
                  as int?,
        src: freezed == src
            ? _value.src
            : src // ignore: cast_nullable_to_non_nullable
                  as String?,
        alt: freezed == alt
            ? _value.alt
            : alt // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        width: freezed == width
            ? _value.width
            : width // ignore: cast_nullable_to_non_nullable
                  as double?,
        height: freezed == height
            ? _value.height
            : height // ignore: cast_nullable_to_non_nullable
                  as double?,
        start: freezed == start
            ? _value.start
            : start // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentAttributesImpl implements _ContentAttributes {
  const _$ContentAttributesImpl({
    this.level,
    this.src,
    this.alt,
    this.title,
    this.width,
    this.height,
    this.start,
  });

  factory _$ContentAttributesImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentAttributesImplFromJson(json);

  @override
  final int? level;
  @override
  final String? src;
  @override
  final String? alt;
  @override
  final String? title;
  @override
  final double? width;
  @override
  final double? height;
  @override
  final int? start;

  @override
  String toString() {
    return 'ContentAttributes(level: $level, src: $src, alt: $alt, title: $title, width: $width, height: $height, start: $start)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentAttributesImpl &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.src, src) || other.src == src) &&
            (identical(other.alt, alt) || other.alt == alt) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.start, start) || other.start == start));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, level, src, alt, title, width, height, start);

  /// Create a copy of ContentAttributes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentAttributesImplCopyWith<_$ContentAttributesImpl> get copyWith =>
      __$$ContentAttributesImplCopyWithImpl<_$ContentAttributesImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ContentAttributesImplToJson(this);
  }
}

abstract class _ContentAttributes implements ContentAttributes {
  const factory _ContentAttributes({
    final int? level,
    final String? src,
    final String? alt,
    final String? title,
    final double? width,
    final double? height,
    final int? start,
  }) = _$ContentAttributesImpl;

  factory _ContentAttributes.fromJson(Map<String, dynamic> json) =
      _$ContentAttributesImpl.fromJson;

  @override
  int? get level;
  @override
  String? get src;
  @override
  String? get alt;
  @override
  String? get title;
  @override
  double? get width;
  @override
  double? get height;
  @override
  int? get start;

  /// Create a copy of ContentAttributes
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContentAttributesImplCopyWith<_$ContentAttributesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ContentMark _$ContentMarkFromJson(Map<String, dynamic> json) {
  return _ContentMark.fromJson(json);
}

/// @nodoc
mixin _$ContentMark {
  String get type => throw _privateConstructorUsedError;
  ContentMarkAttributes? get attrs => throw _privateConstructorUsedError;

  /// Serializes this ContentMark to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ContentMark
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContentMarkCopyWith<ContentMark> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentMarkCopyWith<$Res> {
  factory $ContentMarkCopyWith(
    ContentMark value,
    $Res Function(ContentMark) then,
  ) = _$ContentMarkCopyWithImpl<$Res, ContentMark>;
  @useResult
  $Res call({String type, ContentMarkAttributes? attrs});

  $ContentMarkAttributesCopyWith<$Res>? get attrs;
}

/// @nodoc
class _$ContentMarkCopyWithImpl<$Res, $Val extends ContentMark>
    implements $ContentMarkCopyWith<$Res> {
  _$ContentMarkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentMark
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? attrs = freezed}) {
    return _then(
      _value.copyWith(
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            attrs: freezed == attrs
                ? _value.attrs
                : attrs // ignore: cast_nullable_to_non_nullable
                      as ContentMarkAttributes?,
          )
          as $Val,
    );
  }

  /// Create a copy of ContentMark
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContentMarkAttributesCopyWith<$Res>? get attrs {
    if (_value.attrs == null) {
      return null;
    }

    return $ContentMarkAttributesCopyWith<$Res>(_value.attrs!, (value) {
      return _then(_value.copyWith(attrs: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ContentMarkImplCopyWith<$Res>
    implements $ContentMarkCopyWith<$Res> {
  factory _$$ContentMarkImplCopyWith(
    _$ContentMarkImpl value,
    $Res Function(_$ContentMarkImpl) then,
  ) = __$$ContentMarkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String type, ContentMarkAttributes? attrs});

  @override
  $ContentMarkAttributesCopyWith<$Res>? get attrs;
}

/// @nodoc
class __$$ContentMarkImplCopyWithImpl<$Res>
    extends _$ContentMarkCopyWithImpl<$Res, _$ContentMarkImpl>
    implements _$$ContentMarkImplCopyWith<$Res> {
  __$$ContentMarkImplCopyWithImpl(
    _$ContentMarkImpl _value,
    $Res Function(_$ContentMarkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentMark
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? attrs = freezed}) {
    return _then(
      _$ContentMarkImpl(
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        attrs: freezed == attrs
            ? _value.attrs
            : attrs // ignore: cast_nullable_to_non_nullable
                  as ContentMarkAttributes?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentMarkImpl implements _ContentMark {
  const _$ContentMarkImpl({required this.type, this.attrs});

  factory _$ContentMarkImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentMarkImplFromJson(json);

  @override
  final String type;
  @override
  final ContentMarkAttributes? attrs;

  @override
  String toString() {
    return 'ContentMark(type: $type, attrs: $attrs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentMarkImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.attrs, attrs) || other.attrs == attrs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, attrs);

  /// Create a copy of ContentMark
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentMarkImplCopyWith<_$ContentMarkImpl> get copyWith =>
      __$$ContentMarkImplCopyWithImpl<_$ContentMarkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContentMarkImplToJson(this);
  }
}

abstract class _ContentMark implements ContentMark {
  const factory _ContentMark({
    required final String type,
    final ContentMarkAttributes? attrs,
  }) = _$ContentMarkImpl;

  factory _ContentMark.fromJson(Map<String, dynamic> json) =
      _$ContentMarkImpl.fromJson;

  @override
  String get type;
  @override
  ContentMarkAttributes? get attrs;

  /// Create a copy of ContentMark
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContentMarkImplCopyWith<_$ContentMarkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ContentMarkAttributes _$ContentMarkAttributesFromJson(
  Map<String, dynamic> json,
) {
  return _ContentMarkAttributes.fromJson(json);
}

/// @nodoc
mixin _$ContentMarkAttributes {
  String? get href => throw _privateConstructorUsedError;
  String? get target => throw _privateConstructorUsedError;
  String? get rel => throw _privateConstructorUsedError;
  @JsonKey(name: 'class')
  String? get className => throw _privateConstructorUsedError;

  /// Serializes this ContentMarkAttributes to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ContentMarkAttributes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContentMarkAttributesCopyWith<ContentMarkAttributes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContentMarkAttributesCopyWith<$Res> {
  factory $ContentMarkAttributesCopyWith(
    ContentMarkAttributes value,
    $Res Function(ContentMarkAttributes) then,
  ) = _$ContentMarkAttributesCopyWithImpl<$Res, ContentMarkAttributes>;
  @useResult
  $Res call({
    String? href,
    String? target,
    String? rel,
    @JsonKey(name: 'class') String? className,
  });
}

/// @nodoc
class _$ContentMarkAttributesCopyWithImpl<
  $Res,
  $Val extends ContentMarkAttributes
>
    implements $ContentMarkAttributesCopyWith<$Res> {
  _$ContentMarkAttributesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContentMarkAttributes
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? href = freezed,
    Object? target = freezed,
    Object? rel = freezed,
    Object? className = freezed,
  }) {
    return _then(
      _value.copyWith(
            href: freezed == href
                ? _value.href
                : href // ignore: cast_nullable_to_non_nullable
                      as String?,
            target: freezed == target
                ? _value.target
                : target // ignore: cast_nullable_to_non_nullable
                      as String?,
            rel: freezed == rel
                ? _value.rel
                : rel // ignore: cast_nullable_to_non_nullable
                      as String?,
            className: freezed == className
                ? _value.className
                : className // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ContentMarkAttributesImplCopyWith<$Res>
    implements $ContentMarkAttributesCopyWith<$Res> {
  factory _$$ContentMarkAttributesImplCopyWith(
    _$ContentMarkAttributesImpl value,
    $Res Function(_$ContentMarkAttributesImpl) then,
  ) = __$$ContentMarkAttributesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? href,
    String? target,
    String? rel,
    @JsonKey(name: 'class') String? className,
  });
}

/// @nodoc
class __$$ContentMarkAttributesImplCopyWithImpl<$Res>
    extends
        _$ContentMarkAttributesCopyWithImpl<$Res, _$ContentMarkAttributesImpl>
    implements _$$ContentMarkAttributesImplCopyWith<$Res> {
  __$$ContentMarkAttributesImplCopyWithImpl(
    _$ContentMarkAttributesImpl _value,
    $Res Function(_$ContentMarkAttributesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContentMarkAttributes
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? href = freezed,
    Object? target = freezed,
    Object? rel = freezed,
    Object? className = freezed,
  }) {
    return _then(
      _$ContentMarkAttributesImpl(
        href: freezed == href
            ? _value.href
            : href // ignore: cast_nullable_to_non_nullable
                  as String?,
        target: freezed == target
            ? _value.target
            : target // ignore: cast_nullable_to_non_nullable
                  as String?,
        rel: freezed == rel
            ? _value.rel
            : rel // ignore: cast_nullable_to_non_nullable
                  as String?,
        className: freezed == className
            ? _value.className
            : className // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ContentMarkAttributesImpl implements _ContentMarkAttributes {
  const _$ContentMarkAttributesImpl({
    this.href,
    this.target,
    this.rel,
    @JsonKey(name: 'class') this.className,
  });

  factory _$ContentMarkAttributesImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContentMarkAttributesImplFromJson(json);

  @override
  final String? href;
  @override
  final String? target;
  @override
  final String? rel;
  @override
  @JsonKey(name: 'class')
  final String? className;

  @override
  String toString() {
    return 'ContentMarkAttributes(href: $href, target: $target, rel: $rel, className: $className)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContentMarkAttributesImpl &&
            (identical(other.href, href) || other.href == href) &&
            (identical(other.target, target) || other.target == target) &&
            (identical(other.rel, rel) || other.rel == rel) &&
            (identical(other.className, className) ||
                other.className == className));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, href, target, rel, className);

  /// Create a copy of ContentMarkAttributes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContentMarkAttributesImplCopyWith<_$ContentMarkAttributesImpl>
  get copyWith =>
      __$$ContentMarkAttributesImplCopyWithImpl<_$ContentMarkAttributesImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ContentMarkAttributesImplToJson(this);
  }
}

abstract class _ContentMarkAttributes implements ContentMarkAttributes {
  const factory _ContentMarkAttributes({
    final String? href,
    final String? target,
    final String? rel,
    @JsonKey(name: 'class') final String? className,
  }) = _$ContentMarkAttributesImpl;

  factory _ContentMarkAttributes.fromJson(Map<String, dynamic> json) =
      _$ContentMarkAttributesImpl.fromJson;

  @override
  String? get href;
  @override
  String? get target;
  @override
  String? get rel;
  @override
  @JsonKey(name: 'class')
  String? get className;

  /// Create a copy of ContentMarkAttributes
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContentMarkAttributesImplCopyWith<_$ContentMarkAttributesImpl>
  get copyWith => throw _privateConstructorUsedError;
}
