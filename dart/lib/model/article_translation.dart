//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ArticleTranslation {
  /// Returns a new [ArticleTranslation] instance.
  ArticleTranslation({
    required this.id,
    required this.articleId,
    required this.languageCode,
    required this.title,
    required this.content,
    this.summary,
    this.tags = const [],
    this.translatedAt,
    this.translator,
    this.qualityScore,
    this.createdAt,
    this.updatedAt,
  });

  /// 翻译ID
  String id;

  /// 原文文章ID
  String articleId;

  /// 语言代码
  String languageCode;

  /// 翻译后的标题
  String title;

  /// 翻译后的内容
  String content;

  /// 翻译后的摘要
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? summary;

  /// 翻译后的标签
  List<String> tags;

  /// 翻译时间
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? translatedAt;

  /// 翻译器标识
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? translator;

  /// 翻译质量分数
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  double? qualityScore;

  /// 创建时间
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? createdAt;

  /// 更新时间
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ArticleTranslation &&
    other.id == id &&
    other.articleId == articleId &&
    other.languageCode == languageCode &&
    other.title == title &&
    other.content == content &&
    other.summary == summary &&
    _deepEquality.equals(other.tags, tags) &&
    other.translatedAt == translatedAt &&
    other.translator == translator &&
    other.qualityScore == qualityScore &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (articleId.hashCode) +
    (languageCode.hashCode) +
    (title.hashCode) +
    (content.hashCode) +
    (summary == null ? 0 : summary!.hashCode) +
    (tags.hashCode) +
    (translatedAt == null ? 0 : translatedAt!.hashCode) +
    (translator == null ? 0 : translator!.hashCode) +
    (qualityScore == null ? 0 : qualityScore!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'ArticleTranslation[id=$id, articleId=$articleId, languageCode=$languageCode, title=$title, content=$content, summary=$summary, tags=$tags, translatedAt=$translatedAt, translator=$translator, qualityScore=$qualityScore, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'article_id'] = this.articleId;
      json[r'language_code'] = this.languageCode;
      json[r'title'] = this.title;
      json[r'content'] = this.content;
    if (this.summary != null) {
      json[r'summary'] = this.summary;
    } else {
      json[r'summary'] = null;
    }
      json[r'tags'] = this.tags;
    if (this.translatedAt != null) {
      json[r'translated_at'] = this.translatedAt!.toUtc().toIso8601String();
    } else {
      json[r'translated_at'] = null;
    }
    if (this.translator != null) {
      json[r'translator'] = this.translator;
    } else {
      json[r'translator'] = null;
    }
    if (this.qualityScore != null) {
      json[r'quality_score'] = this.qualityScore;
    } else {
      json[r'quality_score'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt!.toUtc().toIso8601String();
    } else {
      json[r'created_at'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt!.toUtc().toIso8601String();
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [ArticleTranslation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ArticleTranslation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ArticleTranslation[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ArticleTranslation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ArticleTranslation(
        id: mapValueOfType<String>(json, r'id')!,
        articleId: mapValueOfType<String>(json, r'article_id')!,
        languageCode: mapValueOfType<String>(json, r'language_code')!,
        title: mapValueOfType<String>(json, r'title')!,
        content: mapValueOfType<String>(json, r'content')!,
        summary: mapValueOfType<String>(json, r'summary'),
        tags: json[r'tags'] is Iterable
            ? (json[r'tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        translatedAt: mapDateTime(json, r'translated_at', r''),
        translator: mapValueOfType<String>(json, r'translator'),
        qualityScore: mapValueOfType<double>(json, r'quality_score'),
        createdAt: mapDateTime(json, r'created_at', r''),
        updatedAt: mapDateTime(json, r'updated_at', r''),
      );
    }
    return null;
  }

  static List<ArticleTranslation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ArticleTranslation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ArticleTranslation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ArticleTranslation> mapFromJson(dynamic json) {
    final map = <String, ArticleTranslation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ArticleTranslation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ArticleTranslation-objects as value to a dart map
  static Map<String, List<ArticleTranslation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ArticleTranslation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ArticleTranslation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'article_id',
    'language_code',
    'title',
    'content',
  };
}

