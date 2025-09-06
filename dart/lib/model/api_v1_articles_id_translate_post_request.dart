//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiV1ArticlesIdTranslatePostRequest {
  /// Returns a new [ApiV1ArticlesIdTranslatePostRequest] instance.
  ApiV1ArticlesIdTranslatePostRequest({
    required this.targetLanguage,
    this.translationMode = const ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum._('full'),
    this.qualityPreference = const ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum._('balanced'),
  });

  /// 目标语言代码
  String targetLanguage;

  /// 翻译模式
  ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum translationMode;

  /// 质量偏好
  ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum qualityPreference;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApiV1ArticlesIdTranslatePostRequest &&
    other.targetLanguage == targetLanguage &&
    other.translationMode == translationMode &&
    other.qualityPreference == qualityPreference;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (targetLanguage.hashCode) +
    (translationMode.hashCode) +
    (qualityPreference.hashCode);

  @override
  String toString() => 'ApiV1ArticlesIdTranslatePostRequest[targetLanguage=$targetLanguage, translationMode=$translationMode, qualityPreference=$qualityPreference]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'target_language'] = this.targetLanguage;
      json[r'translation_mode'] = this.translationMode;
      json[r'quality_preference'] = this.qualityPreference;
    return json;
  }

  /// Returns a new [ApiV1ArticlesIdTranslatePostRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApiV1ArticlesIdTranslatePostRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ApiV1ArticlesIdTranslatePostRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ApiV1ArticlesIdTranslatePostRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ApiV1ArticlesIdTranslatePostRequest(
        targetLanguage: mapValueOfType<String>(json, r'target_language')!,
        translationMode: ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum.fromJson(json[r'translation_mode']) ?? 'full',
        qualityPreference: ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum.fromJson(json[r'quality_preference']) ?? 'balanced',
      );
    }
    return null;
  }

  static List<ApiV1ArticlesIdTranslatePostRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApiV1ArticlesIdTranslatePostRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApiV1ArticlesIdTranslatePostRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApiV1ArticlesIdTranslatePostRequest> mapFromJson(dynamic json) {
    final map = <String, ApiV1ArticlesIdTranslatePostRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApiV1ArticlesIdTranslatePostRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApiV1ArticlesIdTranslatePostRequest-objects as value to a dart map
  static Map<String, List<ApiV1ArticlesIdTranslatePostRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApiV1ArticlesIdTranslatePostRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApiV1ArticlesIdTranslatePostRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'target_language',
  };
}

/// 翻译模式
class ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum {
  /// Instantiate a new enum with the provided [value].
  const ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const titleOnly = ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum._(r'title_only');
  static const contentOnly = ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum._(r'content_only');
  static const full = ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum._(r'full');

  /// List of all possible values in this [enum][ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum].
  static const values = <ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum>[
    titleOnly,
    contentOnly,
    full,
  ];

  static ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum? fromJson(dynamic value) => ApiV1ArticlesIdTranslatePostRequestTranslationModeEnumTypeTransformer().decode(value);

  static List<ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum] to String,
/// and [decode] dynamic data back to [ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum].
class ApiV1ArticlesIdTranslatePostRequestTranslationModeEnumTypeTransformer {
  factory ApiV1ArticlesIdTranslatePostRequestTranslationModeEnumTypeTransformer() => _instance ??= const ApiV1ArticlesIdTranslatePostRequestTranslationModeEnumTypeTransformer._();

  const ApiV1ArticlesIdTranslatePostRequestTranslationModeEnumTypeTransformer._();

  String encode(ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'title_only': return ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum.titleOnly;
        case r'content_only': return ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum.contentOnly;
        case r'full': return ApiV1ArticlesIdTranslatePostRequestTranslationModeEnum.full;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ApiV1ArticlesIdTranslatePostRequestTranslationModeEnumTypeTransformer] instance.
  static ApiV1ArticlesIdTranslatePostRequestTranslationModeEnumTypeTransformer? _instance;
}


/// 质量偏好
class ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum {
  /// Instantiate a new enum with the provided [value].
  const ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const fast = ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum._(r'fast');
  static const balanced = ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum._(r'balanced');
  static const high = ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum._(r'high');

  /// List of all possible values in this [enum][ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum].
  static const values = <ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum>[
    fast,
    balanced,
    high,
  ];

  static ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum? fromJson(dynamic value) => ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnumTypeTransformer().decode(value);

  static List<ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum] to String,
/// and [decode] dynamic data back to [ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum].
class ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnumTypeTransformer {
  factory ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnumTypeTransformer() => _instance ??= const ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnumTypeTransformer._();

  const ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnumTypeTransformer._();

  String encode(ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'fast': return ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum.fast;
        case r'balanced': return ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum.balanced;
        case r'high': return ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnum.high;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnumTypeTransformer] instance.
  static ApiV1ArticlesIdTranslatePostRequestQualityPreferenceEnumTypeTransformer? _instance;
}


