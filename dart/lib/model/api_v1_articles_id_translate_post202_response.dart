//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiV1ArticlesIdTranslatePost202Response {
  /// Returns a new [ApiV1ArticlesIdTranslatePost202Response] instance.
  ApiV1ArticlesIdTranslatePost202Response({
    this.taskId,
    this.status,
    this.estimatedTime,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? taskId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  /// 预计完成时间（秒）
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? estimatedTime;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ApiV1ArticlesIdTranslatePost202Response &&
    other.taskId == taskId &&
    other.status == status &&
    other.estimatedTime == estimatedTime;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (taskId == null ? 0 : taskId!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (estimatedTime == null ? 0 : estimatedTime!.hashCode);

  @override
  String toString() => 'ApiV1ArticlesIdTranslatePost202Response[taskId=$taskId, status=$status, estimatedTime=$estimatedTime]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.taskId != null) {
      json[r'task_id'] = this.taskId;
    } else {
      json[r'task_id'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.estimatedTime != null) {
      json[r'estimated_time'] = this.estimatedTime;
    } else {
      json[r'estimated_time'] = null;
    }
    return json;
  }

  /// Returns a new [ApiV1ArticlesIdTranslatePost202Response] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ApiV1ArticlesIdTranslatePost202Response? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ApiV1ArticlesIdTranslatePost202Response[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ApiV1ArticlesIdTranslatePost202Response[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ApiV1ArticlesIdTranslatePost202Response(
        taskId: mapValueOfType<String>(json, r'task_id'),
        status: mapValueOfType<String>(json, r'status'),
        estimatedTime: mapValueOfType<int>(json, r'estimated_time'),
      );
    }
    return null;
  }

  static List<ApiV1ArticlesIdTranslatePost202Response> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ApiV1ArticlesIdTranslatePost202Response>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ApiV1ArticlesIdTranslatePost202Response.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ApiV1ArticlesIdTranslatePost202Response> mapFromJson(dynamic json) {
    final map = <String, ApiV1ArticlesIdTranslatePost202Response>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ApiV1ArticlesIdTranslatePost202Response.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ApiV1ArticlesIdTranslatePost202Response-objects as value to a dart map
  static Map<String, List<ApiV1ArticlesIdTranslatePost202Response>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ApiV1ArticlesIdTranslatePost202Response>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ApiV1ArticlesIdTranslatePost202Response.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

