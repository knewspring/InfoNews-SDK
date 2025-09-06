//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class UserEventRequest {
  /// Returns a new [UserEventRequest] instance.
  UserEventRequest({
    this.userId,
    this.sessionId,
    this.articleId,
    required this.eventType,
    this.eventData,
    this.ipAddress,
    this.userAgent,
    this.regionCode,
    this.languageCode,
  });

  /// 用户ID（可选，匿名用户不提供）
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userId;

  /// 会话ID
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sessionId;

  /// 文章ID（某些事件类型必需）
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? articleId;

  /// 事件类型
  UserEventRequestEventTypeEnum eventType;

  /// 事件相关数据
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Object? eventData;

  /// IP地址
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? ipAddress;

  /// 用户代理
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userAgent;

  /// 地区代码
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? regionCode;

  /// 语言代码
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? languageCode;

  @override
  bool operator ==(Object other) => identical(this, other) || other is UserEventRequest &&
    other.userId == userId &&
    other.sessionId == sessionId &&
    other.articleId == articleId &&
    other.eventType == eventType &&
    other.eventData == eventData &&
    other.ipAddress == ipAddress &&
    other.userAgent == userAgent &&
    other.regionCode == regionCode &&
    other.languageCode == languageCode;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (userId == null ? 0 : userId!.hashCode) +
    (sessionId == null ? 0 : sessionId!.hashCode) +
    (articleId == null ? 0 : articleId!.hashCode) +
    (eventType.hashCode) +
    (eventData == null ? 0 : eventData!.hashCode) +
    (ipAddress == null ? 0 : ipAddress!.hashCode) +
    (userAgent == null ? 0 : userAgent!.hashCode) +
    (regionCode == null ? 0 : regionCode!.hashCode) +
    (languageCode == null ? 0 : languageCode!.hashCode);

  @override
  String toString() => 'UserEventRequest[userId=$userId, sessionId=$sessionId, articleId=$articleId, eventType=$eventType, eventData=$eventData, ipAddress=$ipAddress, userAgent=$userAgent, regionCode=$regionCode, languageCode=$languageCode]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.userId != null) {
      json[r'user_id'] = this.userId;
    } else {
      json[r'user_id'] = null;
    }
    if (this.sessionId != null) {
      json[r'session_id'] = this.sessionId;
    } else {
      json[r'session_id'] = null;
    }
    if (this.articleId != null) {
      json[r'article_id'] = this.articleId;
    } else {
      json[r'article_id'] = null;
    }
      json[r'event_type'] = this.eventType;
    if (this.eventData != null) {
      json[r'event_data'] = this.eventData;
    } else {
      json[r'event_data'] = null;
    }
    if (this.ipAddress != null) {
      json[r'ip_address'] = this.ipAddress;
    } else {
      json[r'ip_address'] = null;
    }
    if (this.userAgent != null) {
      json[r'user_agent'] = this.userAgent;
    } else {
      json[r'user_agent'] = null;
    }
    if (this.regionCode != null) {
      json[r'region_code'] = this.regionCode;
    } else {
      json[r'region_code'] = null;
    }
    if (this.languageCode != null) {
      json[r'language_code'] = this.languageCode;
    } else {
      json[r'language_code'] = null;
    }
    return json;
  }

  /// Returns a new [UserEventRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UserEventRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "UserEventRequest[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "UserEventRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UserEventRequest(
        userId: mapValueOfType<String>(json, r'user_id'),
        sessionId: mapValueOfType<String>(json, r'session_id'),
        articleId: mapValueOfType<String>(json, r'article_id'),
        eventType: UserEventRequestEventTypeEnum.fromJson(json[r'event_type'])!,
        eventData: mapValueOfType<Object>(json, r'event_data'),
        ipAddress: mapValueOfType<String>(json, r'ip_address'),
        userAgent: mapValueOfType<String>(json, r'user_agent'),
        regionCode: mapValueOfType<String>(json, r'region_code'),
        languageCode: mapValueOfType<String>(json, r'language_code'),
      );
    }
    return null;
  }

  static List<UserEventRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UserEventRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UserEventRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UserEventRequest> mapFromJson(dynamic json) {
    final map = <String, UserEventRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UserEventRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UserEventRequest-objects as value to a dart map
  static Map<String, List<UserEventRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<UserEventRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UserEventRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'event_type',
  };
}

/// 事件类型
class UserEventRequestEventTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const UserEventRequestEventTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const view = UserEventRequestEventTypeEnum._(r'view');
  static const click = UserEventRequestEventTypeEnum._(r'click');
  static const like = UserEventRequestEventTypeEnum._(r'like');
  static const share = UserEventRequestEventTypeEnum._(r'share');
  static const bookmark = UserEventRequestEventTypeEnum._(r'bookmark');
  static const follow = UserEventRequestEventTypeEnum._(r'follow');
  static const block = UserEventRequestEventTypeEnum._(r'block');
  static const search = UserEventRequestEventTypeEnum._(r'search');

  /// List of all possible values in this [enum][UserEventRequestEventTypeEnum].
  static const values = <UserEventRequestEventTypeEnum>[
    view,
    click,
    like,
    share,
    bookmark,
    follow,
    block,
    search,
  ];

  static UserEventRequestEventTypeEnum? fromJson(dynamic value) => UserEventRequestEventTypeEnumTypeTransformer().decode(value);

  static List<UserEventRequestEventTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UserEventRequestEventTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UserEventRequestEventTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UserEventRequestEventTypeEnum] to String,
/// and [decode] dynamic data back to [UserEventRequestEventTypeEnum].
class UserEventRequestEventTypeEnumTypeTransformer {
  factory UserEventRequestEventTypeEnumTypeTransformer() => _instance ??= const UserEventRequestEventTypeEnumTypeTransformer._();

  const UserEventRequestEventTypeEnumTypeTransformer._();

  String encode(UserEventRequestEventTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a UserEventRequestEventTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UserEventRequestEventTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'view': return UserEventRequestEventTypeEnum.view;
        case r'click': return UserEventRequestEventTypeEnum.click;
        case r'like': return UserEventRequestEventTypeEnum.like;
        case r'share': return UserEventRequestEventTypeEnum.share;
        case r'bookmark': return UserEventRequestEventTypeEnum.bookmark;
        case r'follow': return UserEventRequestEventTypeEnum.follow;
        case r'block': return UserEventRequestEventTypeEnum.block;
        case r'search': return UserEventRequestEventTypeEnum.search;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UserEventRequestEventTypeEnumTypeTransformer] instance.
  static UserEventRequestEventTypeEnumTypeTransformer? _instance;
}


