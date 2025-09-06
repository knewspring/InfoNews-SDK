//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Stats {
  /// Returns a new [Stats] instance.
  Stats({
    required this.totalArticles,
    required this.totalSources,
    required this.totalChannels,
    required this.articlesToday,
    required this.lastUpdated,
  });

  /// 总文章数
  int totalArticles;

  /// 总新闻源数
  int totalSources;

  /// 总频道数
  int totalChannels;

  /// 今日新增文章数
  int articlesToday;

  /// 最后更新时间
  DateTime lastUpdated;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Stats &&
    other.totalArticles == totalArticles &&
    other.totalSources == totalSources &&
    other.totalChannels == totalChannels &&
    other.articlesToday == articlesToday &&
    other.lastUpdated == lastUpdated;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (totalArticles.hashCode) +
    (totalSources.hashCode) +
    (totalChannels.hashCode) +
    (articlesToday.hashCode) +
    (lastUpdated.hashCode);

  @override
  String toString() => 'Stats[totalArticles=$totalArticles, totalSources=$totalSources, totalChannels=$totalChannels, articlesToday=$articlesToday, lastUpdated=$lastUpdated]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'total_articles'] = this.totalArticles;
      json[r'total_sources'] = this.totalSources;
      json[r'total_channels'] = this.totalChannels;
      json[r'articles_today'] = this.articlesToday;
      json[r'last_updated'] = this.lastUpdated.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [Stats] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Stats? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "Stats[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "Stats[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Stats(
        totalArticles: mapValueOfType<int>(json, r'total_articles')!,
        totalSources: mapValueOfType<int>(json, r'total_sources')!,
        totalChannels: mapValueOfType<int>(json, r'total_channels')!,
        articlesToday: mapValueOfType<int>(json, r'articles_today')!,
        lastUpdated: mapDateTime(json, r'last_updated', r'')!,
      );
    }
    return null;
  }

  static List<Stats> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Stats>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Stats.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Stats> mapFromJson(dynamic json) {
    final map = <String, Stats>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Stats.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Stats-objects as value to a dart map
  static Map<String, List<Stats>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Stats>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Stats.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'total_articles',
    'total_sources',
    'total_channels',
    'articles_today',
    'last_updated',
  };
}

