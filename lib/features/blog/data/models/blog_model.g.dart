// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BlogImpl _$$BlogImplFromJson(Map<String, dynamic> json) => _$BlogImpl(
  author: Author.fromJson(json['author'] as Map<String, dynamic>),
  id: json['_id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  featuredImage: json['featuredImage'] as String,
  content: (json['content'] as List<dynamic>)
      .map((e) => Content.fromJson(e as Map<String, dynamic>))
      .toList(),
  category: json['category'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  createdDate: DateTime.parse(json['createdDate'] as String),
  status: json['status'] as String? ?? "draft",
  lastUpdate: DateTime.parse(json['lastUpdate'] as String),
);

Map<String, dynamic> _$$BlogImplToJson(_$BlogImpl instance) =>
    <String, dynamic>{
      'author': instance.author,
      '_id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'featuredImage': instance.featuredImage,
      'content': instance.content,
      'category': instance.category,
      'tags': instance.tags,
      'createdDate': instance.createdDate.toIso8601String(),
      'status': instance.status,
      'lastUpdate': instance.lastUpdate.toIso8601String(),
    };

_$AuthorImpl _$$AuthorImplFromJson(Map<String, dynamic> json) => _$AuthorImpl(
  authorId: json['authorId'] as String?,
  authorName: json['authorName'] as String?,
  authorEmail: json['authorEmail'] as String?,
  authorDesignation: json['authorDesignation'] as String?,
  authorDepartment: json['authorDepartment'] as String?,
);

Map<String, dynamic> _$$AuthorImplToJson(_$AuthorImpl instance) =>
    <String, dynamic>{
      'authorId': instance.authorId,
      'authorName': instance.authorName,
      'authorEmail': instance.authorEmail,
      'authorDesignation': instance.authorDesignation,
      'authorDepartment': instance.authorDepartment,
    };

_$ContentImpl _$$ContentImplFromJson(Map<String, dynamic> json) =>
    _$ContentImpl(
      type: json['type'] as String,
      content: (json['content'] as List<dynamic>?)
          ?.map((e) => ContentItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      attrs: json['attrs'] == null
          ? null
          : ContentAttributes.fromJson(json['attrs'] as Map<String, dynamic>),
      text: json['text'] as String?,
    );

Map<String, dynamic> _$$ContentImplToJson(_$ContentImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'content': instance.content,
      'attrs': instance.attrs,
      'text': instance.text,
    };

_$ContentItemImpl _$$ContentItemImplFromJson(Map<String, dynamic> json) =>
    _$ContentItemImpl(
      type: json['type'] as String,
      text: json['text'] as String?,
      marks: (json['marks'] as List<dynamic>?)
          ?.map((e) => ContentMark.fromJson(e as Map<String, dynamic>))
          .toList(),
      href: json['href'] as String?,
      content: (json['content'] as List<dynamic>?)
          ?.map((e) => Content.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ContentItemImplToJson(_$ContentItemImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'text': instance.text,
      'marks': instance.marks,
      'href': instance.href,
      'content': instance.content,
    };

_$ContentAttributesImpl _$$ContentAttributesImplFromJson(
  Map<String, dynamic> json,
) => _$ContentAttributesImpl(
  level: (json['level'] as num?)?.toInt(),
  src: json['src'] as String?,
  alt: json['alt'] as String?,
  title: json['title'] as String?,
  width: (json['width'] as num?)?.toDouble(),
  height: (json['height'] as num?)?.toDouble(),
  start: (json['start'] as num?)?.toInt(),
);

Map<String, dynamic> _$$ContentAttributesImplToJson(
  _$ContentAttributesImpl instance,
) => <String, dynamic>{
  'level': instance.level,
  'src': instance.src,
  'alt': instance.alt,
  'title': instance.title,
  'width': instance.width,
  'height': instance.height,
  'start': instance.start,
};

_$ContentMarkImpl _$$ContentMarkImplFromJson(Map<String, dynamic> json) =>
    _$ContentMarkImpl(
      type: json['type'] as String,
      attrs: json['attrs'] == null
          ? null
          : ContentMarkAttributes.fromJson(
              json['attrs'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$$ContentMarkImplToJson(_$ContentMarkImpl instance) =>
    <String, dynamic>{'type': instance.type, 'attrs': instance.attrs};

_$ContentMarkAttributesImpl _$$ContentMarkAttributesImplFromJson(
  Map<String, dynamic> json,
) => _$ContentMarkAttributesImpl(
  href: json['href'] as String?,
  target: json['target'] as String?,
  rel: json['rel'] as String?,
  className: json['class'] as String?,
);

Map<String, dynamic> _$$ContentMarkAttributesImplToJson(
  _$ContentMarkAttributesImpl instance,
) => <String, dynamic>{
  'href': instance.href,
  'target': instance.target,
  'rel': instance.rel,
  'class': instance.className,
};
