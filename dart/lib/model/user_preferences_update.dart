//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class UserPreferencesUpdate {
  /// Returns a new [UserPreferencesUpdate] instance.
  UserPreferencesUpdate({
    this.preferredLanguages = const [],
    this.translationMode,
    this.regionCode,
    this.timezone,
    this.quietHoursStart,
    this.quietHoursEnd,
    this.pushEnabled,
    this.pushChannels = const [],
    this.interests = const [],
    this.blockedTopics = const [],
    this.blockedSources = const [],
  });

  /// 首选语言列表
  List<String> preferredLanguages;

  /// 翻译模式
  UserPreferencesUpdateTranslationModeEnum? translationMode;

  /// 用户所在地区
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? regionCode;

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

  @override
  bool operator ==(Object other) => identical(this, other) || other is UserPreferencesUpdate &&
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
    _deepEquality.equals(other.blockedSources, blockedSources);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (preferredLanguages.hashCode) +
    (translationMode == null ? 0 : translationMode!.hashCode) +
    (regionCode == null ? 0 : regionCode!.hashCode) +
    (timezone == null ? 0 : timezone!.hashCode) +
    (quietHoursStart == null ? 0 : quietHoursStart!.hashCode) +
    (quietHoursEnd == null ? 0 : quietHoursEnd!.hashCode) +
    (pushEnabled == null ? 0 : pushEnabled!.hashCode) +
    (pushChannels.hashCode) +
    (interests.hashCode) +
    (blockedTopics.hashCode) +
    (blockedSources.hashCode);

  @override
  String toString() => 'UserPreferencesUpdate[preferredLanguages=$preferredLanguages, translationMode=$translationMode, regionCode=$regionCode, timezone=$timezone, quietHoursStart=$quietHoursStart, quietHoursEnd=$quietHoursEnd, pushEnabled=$pushEnabled, pushChannels=$pushChannels, interests=$interests, blockedTopics=$blockedTopics, blockedSources=$blockedSources]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'preferred_languages'] = this.preferredLanguages;
    if (this.translationMode != null) {
      json[r'translation_mode'] = this.translationMode;
    } else {
      json[r'translation_mode'] = null;
    }
    if (this.regionCode != null) {
      json[r'region_code'] = this.regionCode;
    } else {
      json[r'region_code'] = null;
    }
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
    return json;
  }

  /// Returns a new [UserPreferencesUpdate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UserPreferencesUpdate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "UserPreferencesUpdate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "UserPreferencesUpdate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UserPreferencesUpdate(
        preferredLanguages: json[r'preferred_languages'] is Iterable
            ? (json[r'preferred_languages'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        translationMode: UserPreferencesUpdateTranslationModeEnum.fromJson(json[r'translation_mode']),
        regionCode: mapValueOfType<String>(json, r'region_code'),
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
      );
    }
    return null;
  }

  static List<UserPreferencesUpdate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UserPreferencesUpdate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UserPreferencesUpdate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UserPreferencesUpdate> mapFromJson(dynamic json) {
    final map = <String, UserPreferencesUpdate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UserPreferencesUpdate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UserPreferencesUpdate-objects as value to a dart map
  static Map<String, List<UserPreferencesUpdate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<UserPreferencesUpdate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UserPreferencesUpdate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

/// 翻译模式
class UserPreferencesUpdateTranslationModeEnum {
  /// Instantiate a new enum with the provided [value].
  const UserPreferencesUpdateTranslationModeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const originalOnly = UserPreferencesUpdateTranslationModeEnum._(r'original_only');
  static const translatedOnly = UserPreferencesUpdateTranslationModeEnum._(r'translated_only');
  static const bestAvailable = UserPreferencesUpdateTranslationModeEnum._(r'best_available');
  static const sideBySide = UserPreferencesUpdateTranslationModeEnum._(r'side_by_side');

  /// List of all possible values in this [enum][UserPreferencesUpdateTranslationModeEnum].
  static const values = <UserPreferencesUpdateTranslationModeEnum>[
    originalOnly,
    translatedOnly,
    bestAvailable,
    sideBySide,
  ];

  static UserPreferencesUpdateTranslationModeEnum? fromJson(dynamic value) => UserPreferencesUpdateTranslationModeEnumTypeTransformer().decode(value);

  static List<UserPreferencesUpdateTranslationModeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UserPreferencesUpdateTranslationModeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UserPreferencesUpdateTranslationModeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UserPreferencesUpdateTranslationModeEnum] to String,
/// and [decode] dynamic data back to [UserPreferencesUpdateTranslationModeEnum].
class UserPreferencesUpdateTranslationModeEnumTypeTransformer {
  factory UserPreferencesUpdateTranslationModeEnumTypeTransformer() => _instance ??= const UserPreferencesUpdateTranslationModeEnumTypeTransformer._();

  const UserPreferencesUpdateTranslationModeEnumTypeTransformer._();

  String encode(UserPreferencesUpdateTranslationModeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a UserPreferencesUpdateTranslationModeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UserPreferencesUpdateTranslationModeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'original_only': return UserPreferencesUpdateTranslationModeEnum.originalOnly;
        case r'translated_only': return UserPreferencesUpdateTranslationModeEnum.translatedOnly;
        case r'best_available': return UserPreferencesUpdateTranslationModeEnum.bestAvailable;
        case r'side_by_side': return UserPreferencesUpdateTranslationModeEnum.sideBySide;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UserPreferencesUpdateTranslationModeEnumTypeTransformer] instance.
  static UserPreferencesUpdateTranslationModeEnumTypeTransformer? _instance;
}


