//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Language {
  /// Returns a new [Language] instance.
  Language({
    required this.code,
    required this.name,
    required this.nameLocal,
    this.direction,
    this.isDefault,
  });

  /// 语言代码
  String code;

  /// 语言英文名称
  String name;

  /// 语言本地名称
  String nameLocal;

  /// 文字方向
  LanguageDirectionEnum? direction;

  /// 是否为默认语言
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isDefault;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Language &&
    other.code == code &&
    other.name == name &&
    other.nameLocal == nameLocal &&
    other.direction == direction &&
    other.isDefault == isDefault;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (code.hashCode) +
    (name.hashCode) +
    (nameLocal.hashCode) +
    (direction == null ? 0 : direction!.hashCode) +
    (isDefault == null ? 0 : isDefault!.hashCode);

  @override
  String toString() => 'Language[code=$code, name=$name, nameLocal=$nameLocal, direction=$direction, isDefault=$isDefault]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'code'] = this.code;
      json[r'name'] = this.name;
      json[r'name_local'] = this.nameLocal;
    if (this.direction != null) {
      json[r'direction'] = this.direction;
    } else {
      json[r'direction'] = null;
    }
    if (this.isDefault != null) {
      json[r'is_default'] = this.isDefault;
    } else {
      json[r'is_default'] = null;
    }
    return json;
  }

  /// Returns a new [Language] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Language? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "Language[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "Language[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Language(
        code: mapValueOfType<String>(json, r'code')!,
        name: mapValueOfType<String>(json, r'name')!,
        nameLocal: mapValueOfType<String>(json, r'name_local')!,
        direction: LanguageDirectionEnum.fromJson(json[r'direction']),
        isDefault: mapValueOfType<bool>(json, r'is_default'),
      );
    }
    return null;
  }

  static List<Language> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Language>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Language.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Language> mapFromJson(dynamic json) {
    final map = <String, Language>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Language.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Language-objects as value to a dart map
  static Map<String, List<Language>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Language>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Language.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'code',
    'name',
    'name_local',
  };
}

/// 文字方向
class LanguageDirectionEnum {
  /// Instantiate a new enum with the provided [value].
  const LanguageDirectionEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const ltr = LanguageDirectionEnum._(r'ltr');
  static const rtl = LanguageDirectionEnum._(r'rtl');

  /// List of all possible values in this [enum][LanguageDirectionEnum].
  static const values = <LanguageDirectionEnum>[
    ltr,
    rtl,
  ];

  static LanguageDirectionEnum? fromJson(dynamic value) => LanguageDirectionEnumTypeTransformer().decode(value);

  static List<LanguageDirectionEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <LanguageDirectionEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = LanguageDirectionEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [LanguageDirectionEnum] to String,
/// and [decode] dynamic data back to [LanguageDirectionEnum].
class LanguageDirectionEnumTypeTransformer {
  factory LanguageDirectionEnumTypeTransformer() => _instance ??= const LanguageDirectionEnumTypeTransformer._();

  const LanguageDirectionEnumTypeTransformer._();

  String encode(LanguageDirectionEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a LanguageDirectionEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  LanguageDirectionEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'ltr': return LanguageDirectionEnum.ltr;
        case r'rtl': return LanguageDirectionEnum.rtl;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [LanguageDirectionEnumTypeTransformer] instance.
  static LanguageDirectionEnumTypeTransformer? _instance;
}


