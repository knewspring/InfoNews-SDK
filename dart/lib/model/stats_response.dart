//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class StatsResponse {
  /// Returns a new [StatsResponse] instance.
  StatsResponse({
    this.requestId,
    this.timestamp,
    required this.data,
  });

  /// 请求唯一标识符
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? requestId;

  /// 响应时间戳
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? timestamp;

  Stats data;

  @override
  bool operator ==(Object other) => identical(this, other) || other is StatsResponse &&
    other.requestId == requestId &&
    other.timestamp == timestamp &&
    other.data == data;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (requestId == null ? 0 : requestId!.hashCode) +
    (timestamp == null ? 0 : timestamp!.hashCode) +
    (data.hashCode);

  @override
  String toString() => 'StatsResponse[requestId=$requestId, timestamp=$timestamp, data=$data]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.requestId != null) {
      json[r'request_id'] = this.requestId;
    } else {
      json[r'request_id'] = null;
    }
    if (this.timestamp != null) {
      json[r'timestamp'] = this.timestamp!.toUtc().toIso8601String();
    } else {
      json[r'timestamp'] = null;
    }
      json[r'data'] = this.data;
    return json;
  }

  /// Returns a new [StatsResponse] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static StatsResponse? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "StatsResponse[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "StatsResponse[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return StatsResponse(
        requestId: mapValueOfType<String>(json, r'request_id'),
        timestamp: mapDateTime(json, r'timestamp', r''),
        data: Stats.fromJson(json[r'data'])!,
      );
    }
    return null;
  }

  static List<StatsResponse> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <StatsResponse>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = StatsResponse.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, StatsResponse> mapFromJson(dynamic json) {
    final map = <String, StatsResponse>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = StatsResponse.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of StatsResponse-objects as value to a dart map
  static Map<String, List<StatsResponse>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<StatsResponse>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = StatsResponse.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'data',
  };
}

