//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PageMeta {
  /// Returns a new [PageMeta] instance.
  PageMeta({
    required this.page,
    required this.limit,
    required this.total,
    required this.pages,
  });

  /// 当前页码
  ///
  /// Minimum value: 1
  int page;

  /// 每页数量
  ///
  /// Minimum value: 1
  int limit;

  /// 总记录数
  ///
  /// Minimum value: 0
  int total;

  /// 总页数
  ///
  /// Minimum value: 1
  int pages;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PageMeta &&
    other.page == page &&
    other.limit == limit &&
    other.total == total &&
    other.pages == pages;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (page.hashCode) +
    (limit.hashCode) +
    (total.hashCode) +
    (pages.hashCode);

  @override
  String toString() => 'PageMeta[page=$page, limit=$limit, total=$total, pages=$pages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'page'] = this.page;
      json[r'limit'] = this.limit;
      json[r'total'] = this.total;
      json[r'pages'] = this.pages;
    return json;
  }

  /// Returns a new [PageMeta] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PageMeta? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "PageMeta[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "PageMeta[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return PageMeta(
        page: mapValueOfType<int>(json, r'page')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        total: mapValueOfType<int>(json, r'total')!,
        pages: mapValueOfType<int>(json, r'pages')!,
      );
    }
    return null;
  }

  static List<PageMeta> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PageMeta>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PageMeta.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PageMeta> mapFromJson(dynamic json) {
    final map = <String, PageMeta>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PageMeta.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PageMeta-objects as value to a dart map
  static Map<String, List<PageMeta>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PageMeta>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PageMeta.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'page',
    'limit',
    'total',
    'pages',
  };
}

