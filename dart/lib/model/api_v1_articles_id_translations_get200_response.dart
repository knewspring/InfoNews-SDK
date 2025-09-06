//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiV1ArticlesIdTranslationsGet200Response {
  /// Returns a new [ApiV1ArticlesIdTranslationsGet200Response] instance.
  ApiV1ArticlesIdTranslationsGet200Response({
    this.articleId,
    this.originalLanguage,
    this.translations = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? articleId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? originalLanguage;

  List<ArticleTranslation> translations;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApiV1ArticlesIdTranslationsGet200Response &&
    other.articleId == articleId &&
    other.originalLanguage == originalLanguage &&
    _deepEquality.equals(other.translations, translations);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (articleId == null ? 0 : articleId!.hashCode) +
    (originalLanguage == null ? 0 : originalLanguage!.hashCode) +
    (translations.hashCode);

  @override
  String toString() => 'ApiV1ArticlesIdTranslationsGet200Response[articleId=$articleId, originalLanguage=$originalLanguage, translations=$translations]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.articleId != null) {
      json[r'article_id'] = this.articleId;
    } else {
      json[r'article_id'] = null;
    }
    if (this.originalLanguage != null) {
      json[r'original_language'] = this.originalLanguage;
    } else {
      json[r'original_language'] = null;
    }
      json[r'translations'] = this.translations;
    return json;
  }

  /// Returns a new [ApiV1ArticlesIdTranslationsGet200Response] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApiV1ArticlesIdTranslationsGet200Response? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ApiV1ArticlesIdTranslationsGet200Response[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ApiV1ArticlesIdTranslationsGet200Response[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ApiV1ArticlesIdTranslationsGet200Response(
        articleId: mapValueOfType<String>(json, r'article_id'),
        originalLanguage: mapValueOfType<String>(json, r'original_language'),
        translations: ArticleTranslation.listFromJson(json[r'translations']),
      );
    }
    return null;
  }

  static List<ApiV1ArticlesIdTranslationsGet200Response> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApiV1ArticlesIdTranslationsGet200Response>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApiV1ArticlesIdTranslationsGet200Response.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApiV1ArticlesIdTranslationsGet200Response> mapFromJson(dynamic json) {
    final map = <String, ApiV1ArticlesIdTranslationsGet200Response>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApiV1ArticlesIdTranslationsGet200Response.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApiV1ArticlesIdTranslationsGet200Response-objects as value to a dart map
  static Map<String, List<ApiV1ArticlesIdTranslationsGet200Response>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApiV1ArticlesIdTranslationsGet200Response>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApiV1ArticlesIdTranslationsGet200Response.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

