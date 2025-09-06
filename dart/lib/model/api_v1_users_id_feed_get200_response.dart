//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiV1UsersIdFeedGet200Response {
  /// Returns a new [ApiV1UsersIdFeedGet200Response] instance.
  ApiV1UsersIdFeedGet200Response({
    this.articles = const [],
    this.total,
    this.offset,
    this.limit,
    this.relevanceScores,
  });

  List<ArticleWithTranslation> articles;

  /// 推荐文章总数
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? total;

  /// 当前偏移量
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? offset;

  /// 每页数量
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? limit;

  /// 相关性分数说明
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Object? relevanceScores;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApiV1UsersIdFeedGet200Response &&
    _deepEquality.equals(other.articles, articles) &&
    other.total == total &&
    other.offset == offset &&
    other.limit == limit &&
    other.relevanceScores == relevanceScores;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (articles.hashCode) +
    (total == null ? 0 : total!.hashCode) +
    (offset == null ? 0 : offset!.hashCode) +
    (limit == null ? 0 : limit!.hashCode) +
    (relevanceScores == null ? 0 : relevanceScores!.hashCode);

  @override
  String toString() => 'ApiV1UsersIdFeedGet200Response[articles=$articles, total=$total, offset=$offset, limit=$limit, relevanceScores=$relevanceScores]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'articles'] = this.articles;
    if (this.total != null) {
      json[r'total'] = this.total;
    } else {
      json[r'total'] = null;
    }
    if (this.offset != null) {
      json[r'offset'] = this.offset;
    } else {
      json[r'offset'] = null;
    }
    if (this.limit != null) {
      json[r'limit'] = this.limit;
    } else {
      json[r'limit'] = null;
    }
    if (this.relevanceScores != null) {
      json[r'relevance_scores'] = this.relevanceScores;
    } else {
      json[r'relevance_scores'] = null;
    }
    return json;
  }

  /// Returns a new [ApiV1UsersIdFeedGet200Response] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApiV1UsersIdFeedGet200Response? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ApiV1UsersIdFeedGet200Response[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ApiV1UsersIdFeedGet200Response[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ApiV1UsersIdFeedGet200Response(
        articles: ArticleWithTranslation.listFromJson(json[r'articles']),
        total: mapValueOfType<int>(json, r'total'),
        offset: mapValueOfType<int>(json, r'offset'),
        limit: mapValueOfType<int>(json, r'limit'),
        relevanceScores: mapValueOfType<Object>(json, r'relevance_scores'),
      );
    }
    return null;
  }

  static List<ApiV1UsersIdFeedGet200Response> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApiV1UsersIdFeedGet200Response>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApiV1UsersIdFeedGet200Response.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApiV1UsersIdFeedGet200Response> mapFromJson(dynamic json) {
    final map = <String, ApiV1UsersIdFeedGet200Response>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApiV1UsersIdFeedGet200Response.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApiV1UsersIdFeedGet200Response-objects as value to a dart map
  static Map<String, List<ApiV1UsersIdFeedGet200Response>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApiV1UsersIdFeedGet200Response>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApiV1UsersIdFeedGet200Response.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

