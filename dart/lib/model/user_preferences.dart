//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class UserPreferences {
  /// Returns a new [UserPreferences] instance.
  UserPreferences({
    required this.id,
    required this.userId,
    this.preferredLanguages = const [],
    required this.translationMode,
    required this.regionCode,
    this.timezone,
    this.quietHoursStart,
    this.quietHoursEnd,
    this.pushEnabled,
    this.pushChannels = const [],
    this.interests = const [],
    this.blockedTopics = const [],
    this.blockedSources = const [],
    this.createdAt,
    this.updatedAt,
  });

  /// 偏好设置ID
  String id;

  /// 用户ID
  String userId;

  /// 首选语言列表（按优先级排序）
  List<String> preferredLanguages;

  /// 翻译模式
  UserPreferencesTranslationModeEnum translationMode;

  /// 用户所在地区
  String regionCode;

  /// 用户时区
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? timezone;

  /// 安静时段开始时间
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? quietHoursStart;

  /// 安静时段结束时间
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? quietHoursEnd;

  /// 是否启用推送
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? pushEnabled;

  /// 推送渠道
  List<String> pushChannels;

  /// 用户兴趣标签
  List<String> interests;

  /// 屏蔽的主题
  List<String> blockedTopics;

  /// 屏蔽的新闻源
  List<String> blockedSources;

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
  bool operator ==(Object other) => identical(this, other) || other is UserPreferences &&
    other.id == id &&
    other.userId == userId &&
    _deepEquality.equals(other.preferredLanguages, preferredLanguages) &&
    other.translationMode == translationMode &&
    other.regionCode == regionCode &&
    other.timezone == timezone &&
    other.quietHoursStart == quietHoursStart &&
    other.quietHoursEnd == quietHoursEnd &&
    other.pushEnabled == pushEnabled &&
    _deepEquality.equals(other.pushChannels, pushChannels) &&
    _deepEquality.equals(other.interests, interests) &&
    _deepEquality.equals(other.blockedTopics, blockedTopics) &&
    _deepEquality.equals(other.blockedSources, blockedSources) &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (userId.hashCode) +
    (preferredLanguages.hashCode) +
    (translationMode.hashCode) +
    (regionCode.hashCode) +
    (timezone == null ? 0 : timezone!.hashCode) +
    (quietHoursStart == null ? 0 : quietHoursStart!.hashCode) +
    (quietHoursEnd == null ? 0 : quietHoursEnd!.hashCode) +
    (pushEnabled == null ? 0 : pushEnabled!.hashCode) +
    (pushChannels.hashCode) +
    (interests.hashCode) +
    (blockedTopics.hashCode) +
    (blockedSources.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'UserPreferences[id=$id, userId=$userId, preferredLanguages=$preferredLanguages, translationMode=$translationMode, regionCode=$regionCode, timezone=$timezone, quietHoursStart=$quietHoursStart, quietHoursEnd=$quietHoursEnd, pushEnabled=$pushEnabled, pushChannels=$pushChannels, interests=$interests, blockedTopics=$blockedTopics, blockedSources=$blockedSources, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'user_id'] = this.userId;
      json[r'preferred_languages'] = this.preferredLanguages;
      json[r'translation_mode'] = this.translationMode;
      json[r'region_code'] = this.regionCode;
    if (this.timezone != null) {
      json[r'timezone'] = this.timezone;
    } else {
      json[r'timezone'] = null;
    }
    if (this.quietHoursStart != null) {
      json[r'quiet_hours_start'] = this.quietHoursStart;
    } else {
      json[r'quiet_hours_start'] = null;
    }
    if (this.quietHoursEnd != null) {
      json[r'quiet_hours_end'] = this.quietHoursEnd;
    } else {
      json[r'quiet_hours_end'] = null;
    }
    if (this.pushEnabled != null) {
      json[r'push_enabled'] = this.pushEnabled;
    } else {
      json[r'push_enabled'] = null;
    }
      json[r'push_channels'] = this.pushChannels;
      json[r'interests'] = this.interests;
      json[r'blocked_topics'] = this.blockedTopics;
      json[r'blocked_sources'] = this.blockedSources;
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

  /// Returns a new [UserPreferences] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UserPreferences? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "UserPreferences[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "UserPreferences[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UserPreferences(
        id: mapValueOfType<String>(json, r'id')!,
        userId: mapValueOfType<String>(json, r'user_id')!,
        preferredLanguages: json[r'preferred_languages'] is Iterable
            ? (json[r'preferred_languages'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        translationMode: UserPreferencesTranslationModeEnum.fromJson(json[r'translation_mode'])!,
        regionCode: mapValueOfType<String>(json, r'region_code')!,
        timezone: mapValueOfType<String>(json, r'timezone'),
        quietHoursStart: mapValueOfType<String>(json, r'quiet_hours_start'),
        quietHoursEnd: mapValueOfType<String>(json, r'quiet_hours_end'),
        pushEnabled: mapValueOfType<bool>(json, r'push_enabled'),
        pushChannels: json[r'push_channels'] is Iterable
            ? (json[r'push_channels'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        interests: json[r'interests'] is Iterable
            ? (json[r'interests'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        blockedTopics: json[r'blocked_topics'] is Iterable
            ? (json[r'blocked_topics'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        blockedSources: json[r'blocked_sources'] is Iterable
            ? (json[r'blocked_sources'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        createdAt: mapDateTime(json, r'created_at', r''),
        updatedAt: mapDateTime(json, r'updated_at', r''),
      );
    }
    return null;
  }

  static List<UserPreferences> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UserPreferences>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UserPreferences.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UserPreferences> mapFromJson(dynamic json) {
    final map = <String, UserPreferences>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UserPreferences.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UserPreferences-objects as value to a dart map
  static Map<String, List<UserPreferences>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<UserPreferences>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UserPreferences.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'user_id',
    'preferred_languages',
    'translation_mode',
    'region_code',
  };
}

/// 翻译模式
class UserPreferencesTranslationModeEnum {
  /// Instantiate a new enum with the provided [value].
  const UserPreferencesTranslationModeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const originalOnly = UserPreferencesTranslationModeEnum._(r'original_only');
  static const translatedOnly = UserPreferencesTranslationModeEnum._(r'translated_only');
  static const bestAvailable = UserPreferencesTranslationModeEnum._(r'best_available');
  static const sideBySide = UserPreferencesTranslationModeEnum._(r'side_by_side');

  /// List of all possible values in this [enum][UserPreferencesTranslationModeEnum].
  static const values = <UserPreferencesTranslationModeEnum>[
    originalOnly,
    translatedOnly,
    bestAvailable,
    sideBySide,
  ];

  static UserPreferencesTranslationModeEnum? fromJson(dynamic value) => UserPreferencesTranslationModeEnumTypeTransformer().decode(value);

  static List<UserPreferencesTranslationModeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UserPreferencesTranslationModeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UserPreferencesTranslationModeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UserPreferencesTranslationModeEnum] to String,
/// and [decode] dynamic data back to [UserPreferencesTranslationModeEnum].
class UserPreferencesTranslationModeEnumTypeTransformer {
  factory UserPreferencesTranslationModeEnumTypeTransformer() => _instance ??= const UserPreferencesTranslationModeEnumTypeTransformer._();

  const UserPreferencesTranslationModeEnumTypeTransformer._();

  String encode(UserPreferencesTranslationModeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a UserPreferencesTranslationModeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UserPreferencesTranslationModeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'original_only': return UserPreferencesTranslationModeEnum.originalOnly;
        case r'translated_only': return UserPreferencesTranslationModeEnum.translatedOnly;
        case r'best_available': return UserPreferencesTranslationModeEnum.bestAvailable;
        case r'side_by_side': return UserPreferencesTranslationModeEnum.sideBySide;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UserPreferencesTranslationModeEnumTypeTransformer] instance.
  static UserPreferencesTranslationModeEnumTypeTransformer? _instance;
}


