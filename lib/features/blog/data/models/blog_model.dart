import 'package:freezed_annotation/freezed_annotation.dart';

part 'blog_model.freezed.dart';
part 'blog_model.g.dart';

@freezed
class Blog with _$Blog {
  const factory Blog({
    required Author author,
    @JsonKey(name: '_id') required String id,
    required String title,
    required String description,
    required String featuredImage,
    required List<Content> content,
    String? category,
    @Default([]) List<String> tags,
    required DateTime createdDate,
    @Default("draft") String status,
    required DateTime lastUpdate,
  }) = _Blog;

  factory Blog.fromJson(Map<String, dynamic> json) => _$BlogFromJson(json);
}

@freezed
class Author with _$Author {
  const factory Author({
    String? authorId,
    String? authorName,
    String? authorEmail,
    String? authorDesignation,
    String? authorDepartment,
  }) = _Author;

  factory Author.fromJson(Map<String, dynamic> json) => _$AuthorFromJson(json);
}

@freezed
class Content with _$Content {
  const factory Content({
    required String type,
    List<ContentItem>? content,
    ContentAttributes? attrs,
    String? text,
  }) = _Content;

  factory Content.fromJson(Map<String, dynamic> json) => _$ContentFromJson(json);
}

@freezed
class ContentItem with _$ContentItem {
  const factory ContentItem({
    required String type,
    String? text,
    List<ContentMark>? marks,
    String? href,
    List<Content>? content,
  }) = _ContentItem;

  factory ContentItem.fromJson(Map<String, dynamic> json) => _$ContentItemFromJson(json);
}

@freezed
class ContentAttributes with _$ContentAttributes {
  const factory ContentAttributes({
    int? level,
    String? src,
    String? alt,
    String? title,
    double? width,
    double? height,
    int? start,
  }) = _ContentAttributes;

  factory ContentAttributes.fromJson(Map<String, dynamic> json) => _$ContentAttributesFromJson(json);
}

@freezed
class ContentMark with _$ContentMark {
  const factory ContentMark({
    required String type,
    ContentMarkAttributes? attrs,
  }) = _ContentMark;

  factory ContentMark.fromJson(Map<String, dynamic> json) => _$ContentMarkFromJson(json);
}

@freezed
class ContentMarkAttributes with _$ContentMarkAttributes {
  const factory ContentMarkAttributes({
    String? href,
    String? target,
    String? rel,
    @JsonKey(name: 'class') String? className,
  }) = _ContentMarkAttributes;

  factory ContentMarkAttributes.fromJson(Map<String, dynamic> json) => _$ContentMarkAttributesFromJson(json);
}