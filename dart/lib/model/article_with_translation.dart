//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ArticleWithTranslation {
  /// Returns a new [ArticleWithTranslation] instance.
  ArticleWithTranslation({
    required this.id,
    required this.title,
    required this.content,
    required this.url,
    this.author,
    this.category,
    this.language,
    required this.publishedAt,
    required this.createdAt,
    this.updatedAt,
    this.channelId,
    this.channel,
    this.sourceId,
    this.source_,
    this.tags = const [],
    this.summary,
    this.imageUrl,
    this.regionCodes = const [],
    this.primaryLanguage,
    this.topicTags = const [],
    this.qualityScore,
    this.geoVisibilityPolicy,
    this.translation,
    this.relevanceScore,
    this.displayLanguage,
  });

  /// 文章唯一标识符
  String id;

  /// 文章标题
  String title;

  /// 文章内容摘要
  String content;

  /// 文章原始链接
  String url;

  /// 文章作者
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? author;

  /// 文章分类
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? category;

  /// 文章语言
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? language;

  /// 文章发布时间
  DateTime publishedAt;

  /// 记录创建时间
  DateTime createdAt;

  /// 记录更新时间
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? updatedAt;

  /// 所属频道ID
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? channelId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Channel? channel;

  /// 新闻源ID
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sourceId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ModelSource? source_;

  /// 文章标签
  List<String> tags;

  /// 文章摘要
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? summary;

  /// 文章配图URL
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? imageUrl;

  /// 文章可见地区
  List<String> regionCodes;

  /// 文章主要语言
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? primaryLanguage;

  /// 主题标签
  List<String> topicTags;

  /// 文章质量分数
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  double? qualityScore;

  /// 地理可见性策略
  ArticleWithTranslationGeoVisibilityPolicyEnum? geoVisibilityPolicy;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ArticleTranslation? translation;

  /// 相关性分数
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  double? relevanceScore;

  /// 显示语言
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? displayLanguage;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ArticleWithTranslation &&
    other.id == id &&
    other.title == title &&
    other.content == content &&
    other.url == url &&
    other.author == author &&
    other.category == category &&
    other.language == language &&
    other.publishedAt == publishedAt &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.channelId == channelId &&
    other.channel == channel &&
    other.sourceId == sourceId &&
    other.source_ == source_ &&
    _deepEquality.equals(other.tags, tags) &&
    other.summary == summary &&
    other.imageUrl == imageUrl &&
    _deepEquality.equals(other.regionCodes, regionCodes) &&
    other.primaryLanguage == primaryLanguage &&
    _deepEquality.equals(other.topicTags, topicTags) &&
    other.qualityScore == qualityScore &&
    other.geoVisibilityPolicy == geoVisibilityPolicy &&
    other.translation == translation &&
    other.relevanceScore == relevanceScore &&
    other.displayLanguage == displayLanguage;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (title.hashCode) +
    (content.hashCode) +
    (url.hashCode) +
    (author == null ? 0 : author!.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (language == null ? 0 : language!.hashCode) +
    (publishedAt.hashCode) +
    (createdAt.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (channelId == null ? 0 : channelId!.hashCode) +
    (channel == null ? 0 : channel!.hashCode) +
    (sourceId == null ? 0 : sourceId!.hashCode) +
    (source_ == null ? 0 : source_!.hashCode) +
    (tags.hashCode) +
    (summary == null ? 0 : summary!.hashCode) +
    (imageUrl == null ? 0 : imageUrl!.hashCode) +
    (regionCodes.hashCode) +
    (primaryLanguage == null ? 0 : primaryLanguage!.hashCode) +
    (topicTags.hashCode) +
    (qualityScore == null ? 0 : qualityScore!.hashCode) +
    (geoVisibilityPolicy == null ? 0 : geoVisibilityPolicy!.hashCode) +
    (translation == null ? 0 : translation!.hashCode) +
    (relevanceScore == null ? 0 : relevanceScore!.hashCode) +
    (displayLanguage == null ? 0 : displayLanguage!.hashCode);

  @override
  String toString() => 'ArticleWithTranslation[id=$id, title=$title, content=$content, url=$url, author=$author, category=$category, language=$language, publishedAt=$publishedAt, createdAt=$createdAt, updatedAt=$updatedAt, channelId=$channelId, channel=$channel, sourceId=$sourceId, source_=$source_, tags=$tags, summary=$summary, imageUrl=$imageUrl, regionCodes=$regionCodes, primaryLanguage=$primaryLanguage, topicTags=$topicTags, qualityScore=$qualityScore, geoVisibilityPolicy=$geoVisibilityPolicy, translation=$translation, relevanceScore=$relevanceScore, displayLanguage=$displayLanguage]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'title'] = this.title;
      json[r'content'] = this.content;
      json[r'url'] = this.url;
    if (this.author != null) {
      json[r'author'] = this.author;
    } else {
      json[r'author'] = null;
    }
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
      json[r'published_at'] = this.publishedAt.toUtc().toIso8601String();
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt!.toUtc().toIso8601String();
    } else {
      json[r'updated_at'] = null;
    }
    if (this.channelId != null) {
      json[r'channel_id'] = this.channelId;
    } else {
      json[r'channel_id'] = null;
    }
    if (this.channel != null) {
      json[r'channel'] = this.channel;
    } else {
      json[r'channel'] = null;
    }
    if (this.sourceId != null) {
      json[r'source_id'] = this.sourceId;
    } else {
      json[r'source_id'] = null;
    }
    if (this.source_ != null) {
      json[r'source'] = this.source_;
    } else {
      json[r'source'] = null;
    }
      json[r'tags'] = this.tags;
    if (this.summary != null) {
      json[r'summary'] = this.summary;
    } else {
      json[r'summary'] = null;
    }
    if (this.imageUrl != null) {
      json[r'image_url'] = this.imageUrl;
    } else {
      json[r'image_url'] = null;
    }
      json[r'region_codes'] = this.regionCodes;
    if (this.primaryLanguage != null) {
      json[r'primary_language'] = this.primaryLanguage;
    } else {
      json[r'primary_language'] = null;
    }
      json[r'topic_tags'] = this.topicTags;
    if (this.qualityScore != null) {
      json[r'quality_score'] = this.qualityScore;
    } else {
      json[r'quality_score'] = null;
    }
    if (this.geoVisibilityPolicy != null) {
      json[r'geo_visibility_policy'] = this.geoVisibilityPolicy;
    } else {
      json[r'geo_visibility_policy'] = null;
    }
    if (this.translation != null) {
      json[r'translation'] = this.translation;
    } else {
      json[r'translation'] = null;
    }
    if (this.relevanceScore != null) {
      json[r'relevance_score'] = this.relevanceScore;
    } else {
      json[r'relevance_score'] = null;
    }
    if (this.displayLanguage != null) {
      json[r'display_language'] = this.displayLanguage;
    } else {
      json[r'display_language'] = null;
    }
    return json;
  }

  /// Returns a new [ArticleWithTranslation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ArticleWithTranslation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ArticleWithTranslation[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ArticleWithTranslation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ArticleWithTranslation(
        id: mapValueOfType<String>(json, r'id')!,
        title: mapValueOfType<String>(json, r'title')!,
        content: mapValueOfType<String>(json, r'content')!,
        url: mapValueOfType<String>(json, r'url')!,
        author: mapValueOfType<String>(json, r'author'),
        category: mapValueOfType<String>(json, r'category'),
        language: mapValueOfType<String>(json, r'language'),
        publishedAt: mapDateTime(json, r'published_at', r'')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r''),
        channelId: mapValueOfType<String>(json, r'channel_id'),
        channel: Channel.fromJson(json[r'channel']),
        sourceId: mapValueOfType<String>(json, r'source_id'),
        source_: ModelSource.fromJson(json[r'source']),
        tags: json[r'tags'] is Iterable
            ? (json[r'tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        summary: mapValueOfType<String>(json, r'summary'),
        imageUrl: mapValueOfType<String>(json, r'image_url'),
        regionCodes: json[r'region_codes'] is Iterable
            ? (json[r'region_codes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        primaryLanguage: mapValueOfType<String>(json, r'primary_language'),
        topicTags: json[r'topic_tags'] is Iterable
            ? (json[r'topic_tags'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        qualityScore: mapValueOfType<double>(json, r'quality_score'),
        geoVisibilityPolicy: ArticleWithTranslationGeoVisibilityPolicyEnum.fromJson(json[r'geo_visibility_policy']),
        translation: ArticleTranslation.fromJson(json[r'translation']),
        relevanceScore: mapValueOfType<double>(json, r'relevance_score'),
        displayLanguage: mapValueOfType<String>(json, r'display_language'),
      );
    }
    return null;
  }

  static List<ArticleWithTranslation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ArticleWithTranslation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ArticleWithTranslation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ArticleWithTranslation> mapFromJson(dynamic json) {
    final map = <String, ArticleWithTranslation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ArticleWithTranslation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ArticleWithTranslation-objects as value to a dart map
  static Map<String, List<ArticleWithTranslation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ArticleWithTranslation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ArticleWithTranslation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'title',
    'content',
    'url',
    'published_at',
    'created_at',
  };
}

/// 地理可见性策略
class ArticleWithTranslationGeoVisibilityPolicyEnum {
  /// Instantiate a new enum with the provided [value].
  const ArticleWithTranslationGeoVisibilityPolicyEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const public = ArticleWithTranslationGeoVisibilityPolicyEnum._(r'public');
  static const regionOnly = ArticleWithTranslationGeoVisibilityPolicyEnum._(r'region_only');
  static const whitelist = ArticleWithTranslationGeoVisibilityPolicyEnum._(r'whitelist');
  static const blacklist = ArticleWithTranslationGeoVisibilityPolicyEnum._(r'blacklist');

  /// List of all possible values in this [enum][ArticleWithTranslationGeoVisibilityPolicyEnum].
  static const values = <ArticleWithTranslationGeoVisibilityPolicyEnum>[
    public,
    regionOnly,
    whitelist,
    blacklist,
  ];

  static ArticleWithTranslationGeoVisibilityPolicyEnum? fromJson(dynamic value) => ArticleWithTranslationGeoVisibilityPolicyEnumTypeTransformer().decode(value);

  static List<ArticleWithTranslationGeoVisibilityPolicyEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ArticleWithTranslationGeoVisibilityPolicyEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ArticleWithTranslationGeoVisibilityPolicyEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ArticleWithTranslationGeoVisibilityPolicyEnum] to String,
/// and [decode] dynamic data back to [ArticleWithTranslationGeoVisibilityPolicyEnum].
class ArticleWithTranslationGeoVisibilityPolicyEnumTypeTransformer {
  factory ArticleWithTranslationGeoVisibilityPolicyEnumTypeTransformer() => _instance ??= const ArticleWithTranslationGeoVisibilityPolicyEnumTypeTransformer._();

  const ArticleWithTranslationGeoVisibilityPolicyEnumTypeTransformer._();

  String encode(ArticleWithTranslationGeoVisibilityPolicyEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ArticleWithTranslationGeoVisibilityPolicyEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ArticleWithTranslationGeoVisibilityPolicyEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'public': return ArticleWithTranslationGeoVisibilityPolicyEnum.public;
        case r'region_only': return ArticleWithTranslationGeoVisibilityPolicyEnum.regionOnly;
        case r'whitelist': return ArticleWithTranslationGeoVisibilityPolicyEnum.whitelist;
        case r'blacklist': return ArticleWithTranslationGeoVisibilityPolicyEnum.blacklist;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ArticleWithTranslationGeoVisibilityPolicyEnumTypeTransformer] instance.
  static ArticleWithTranslationGeoVisibilityPolicyEnumTypeTransformer? _instance;
}


