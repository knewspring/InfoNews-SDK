//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

library openapi.api;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'api_client.dart';
part 'api_helper.dart';
part 'api_exception.dart';
part 'auth/authentication.dart';
part 'auth/api_key_auth.dart';
part 'auth/oauth.dart';
part 'auth/http_basic_auth.dart';
part 'auth/http_bearer_auth.dart';

part 'api/default_api.dart';

part 'model/api_v1_articles_id_translate_post202_response.dart';
part 'model/api_v1_articles_id_translate_post_request.dart';
part 'model/api_v1_articles_id_translations_get200_response.dart';
part 'model/api_v1_feedback_post200_response.dart';
part 'model/api_v1_languages_get200_response.dart';
part 'model/api_v1_regions_get200_response.dart';
part 'model/api_v1_users_id_feed_get200_response.dart';
part 'model/article.dart';
part 'model/article_list_response.dart';
part 'model/article_response.dart';
part 'model/article_search_response.dart';
part 'model/article_translation.dart';
part 'model/article_with_translation.dart';
part 'model/base_response.dart';
part 'model/channel.dart';
part 'model/channel_list_response.dart';
part 'model/channel_response.dart';
part 'model/error.dart';
part 'model/health_get200_response.dart';
part 'model/language.dart';
part 'model/model_source.dart';
part 'model/page_meta.dart';
part 'model/region.dart';
part 'model/source_list_response.dart';
part 'model/source_response.dart';
part 'model/stats.dart';
part 'model/stats_response.dart';
part 'model/user_event_request.dart';
part 'model/user_preferences.dart';
part 'model/user_preferences_update.dart';


/// An [ApiClient] instance that uses the default values obtained from
/// the OpenAPI specification file.
var defaultApiClient = ApiClient();

const _delimiters = {'csv': ',', 'ssv': ' ', 'tsv': '\t', 'pipes': '|'};
const _dateEpochMarker = 'epoch';
const _deepEquality = DeepCollectionEquality();
final _dateFormatter = DateFormat('yyyy-MM-dd');
final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

bool _isEpochMarker(String? pattern) => pattern == _dateEpochMarker || pattern == '/$_dateEpochMarker/';
