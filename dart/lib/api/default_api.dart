//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.12

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class DefaultApi {
  DefaultApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// 获取文章列表
  ///
  /// 获取新闻文章列表，支持分页、筛选和排序。  支持以下筛选条件： - channel_id: 按频道筛选 - category: 按分类筛选   - language: 按语言筛选 - page: 页码（默认1） - limit: 每页数量（默认20，最大100） 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   页码
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [String] channelId:
  ///   频道ID
  ///
  /// * [String] category:
  ///   文章分类
  ///
  /// * [String] language:
  ///   文章语言
  ///
  /// * [String] sort:
  ///   排序字段
  ///
  /// * [String] order:
  ///   排序方向
  Future<Response> apiV1ArticlesGetWithHttpInfo({ int? page, int? limit, String? channelId, String? category, String? language, String? sort, String? order, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/articles';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (channelId != null) {
      queryParams.addAll(_queryParams('', 'channel_id', channelId));
    }
    if (category != null) {
      queryParams.addAll(_queryParams('', 'category', category));
    }
    if (language != null) {
      queryParams.addAll(_queryParams('', 'language', language));
    }
    if (sort != null) {
      queryParams.addAll(_queryParams('', 'sort', sort));
    }
    if (order != null) {
      queryParams.addAll(_queryParams('', 'order', order));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取文章列表
  ///
  /// 获取新闻文章列表，支持分页、筛选和排序。  支持以下筛选条件： - channel_id: 按频道筛选 - category: 按分类筛选   - language: 按语言筛选 - page: 页码（默认1） - limit: 每页数量（默认20，最大100） 
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   页码
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [String] channelId:
  ///   频道ID
  ///
  /// * [String] category:
  ///   文章分类
  ///
  /// * [String] language:
  ///   文章语言
  ///
  /// * [String] sort:
  ///   排序字段
  ///
  /// * [String] order:
  ///   排序方向
  Future<ArticleListResponse?> apiV1ArticlesGet({ int? page, int? limit, String? channelId, String? category, String? language, String? sort, String? order, }) async {
    final response = await apiV1ArticlesGetWithHttpInfo( page: page, limit: limit, channelId: channelId, category: category, language: language, sort: sort, order: order, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleListResponse',) as ArticleListResponse;
    
    }
    return null;
  }

  /// 获取单篇文章
  ///
  /// 根据文章ID获取单篇文章的详细信息
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   文章ID
  Future<Response> apiV1ArticlesIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/articles/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取单篇文章
  ///
  /// 根据文章ID获取单篇文章的详细信息
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   文章ID
  Future<ArticleResponse?> apiV1ArticlesIdGet(String id,) async {
    final response = await apiV1ArticlesIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleResponse',) as ArticleResponse;
    
    }
    return null;
  }

  /// 翻译文章
  ///
  /// 将文章翻译为指定语言  支持以下翻译模式： - title_only: 仅翻译标题 - content_only: 仅翻译内容 - full: 完整翻译（标题+内容+摘要） 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   文章ID
  ///
  /// * [ApiV1ArticlesIdTranslatePostRequest] apiV1ArticlesIdTranslatePostRequest (required):
  Future<Response> apiV1ArticlesIdTranslatePostWithHttpInfo(String id, ApiV1ArticlesIdTranslatePostRequest apiV1ArticlesIdTranslatePostRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/articles/{id}/translate'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = apiV1ArticlesIdTranslatePostRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 翻译文章
  ///
  /// 将文章翻译为指定语言  支持以下翻译模式： - title_only: 仅翻译标题 - content_only: 仅翻译内容 - full: 完整翻译（标题+内容+摘要） 
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   文章ID
  ///
  /// * [ApiV1ArticlesIdTranslatePostRequest] apiV1ArticlesIdTranslatePostRequest (required):
  Future<ApiV1ArticlesIdTranslatePost202Response?> apiV1ArticlesIdTranslatePost(String id, ApiV1ArticlesIdTranslatePostRequest apiV1ArticlesIdTranslatePostRequest,) async {
    final response = await apiV1ArticlesIdTranslatePostWithHttpInfo(id, apiV1ArticlesIdTranslatePostRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApiV1ArticlesIdTranslatePost202Response',) as ApiV1ArticlesIdTranslatePost202Response;
    
    }
    return null;
  }

  /// 获取文章翻译列表
  ///
  /// 获取指定文章的所有可用翻译版本
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   文章ID
  Future<Response> apiV1ArticlesIdTranslationsGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/articles/{id}/translations'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取文章翻译列表
  ///
  /// 获取指定文章的所有可用翻译版本
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   文章ID
  Future<ApiV1ArticlesIdTranslationsGet200Response?> apiV1ArticlesIdTranslationsGet(String id,) async {
    final response = await apiV1ArticlesIdTranslationsGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApiV1ArticlesIdTranslationsGet200Response',) as ApiV1ArticlesIdTranslationsGet200Response;
    
    }
    return null;
  }

  /// 搜索文章
  ///
  /// 使用全文搜索功能搜索文章。  支持以下搜索参数： - q: 搜索关键词 - channel_id: 按频道筛选 - category: 按分类筛选 - language: 按语言筛选 - start_date: 开始日期（YYYY-MM-DD） - end_date: 结束日期（YYYY-MM-DD） - page: 页码 - limit: 每页数量 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///   搜索关键词
  ///
  /// * [String] channelId:
  ///   频道ID
  ///
  /// * [String] category:
  ///   文章分类
  ///
  /// * [String] language:
  ///   文章语言
  ///
  /// * [DateTime] startDate:
  ///   开始日期
  ///
  /// * [DateTime] endDate:
  ///   结束日期
  ///
  /// * [int] page:
  ///   页码
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [String] sort:
  ///   排序字段
  ///
  /// * [String] order:
  ///   排序方向
  Future<Response> apiV1ArticlesSearchGetWithHttpInfo(String q, { String? channelId, String? category, String? language, DateTime? startDate, DateTime? endDate, int? page, int? limit, String? sort, String? order, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/articles/search';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

      queryParams.addAll(_queryParams('', 'q', q));
    if (channelId != null) {
      queryParams.addAll(_queryParams('', 'channel_id', channelId));
    }
    if (category != null) {
      queryParams.addAll(_queryParams('', 'category', category));
    }
    if (language != null) {
      queryParams.addAll(_queryParams('', 'language', language));
    }
    if (startDate != null) {
      queryParams.addAll(_queryParams('', 'start_date', startDate));
    }
    if (endDate != null) {
      queryParams.addAll(_queryParams('', 'end_date', endDate));
    }
    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (sort != null) {
      queryParams.addAll(_queryParams('', 'sort', sort));
    }
    if (order != null) {
      queryParams.addAll(_queryParams('', 'order', order));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 搜索文章
  ///
  /// 使用全文搜索功能搜索文章。  支持以下搜索参数： - q: 搜索关键词 - channel_id: 按频道筛选 - category: 按分类筛选 - language: 按语言筛选 - start_date: 开始日期（YYYY-MM-DD） - end_date: 结束日期（YYYY-MM-DD） - page: 页码 - limit: 每页数量 
  ///
  /// Parameters:
  ///
  /// * [String] q (required):
  ///   搜索关键词
  ///
  /// * [String] channelId:
  ///   频道ID
  ///
  /// * [String] category:
  ///   文章分类
  ///
  /// * [String] language:
  ///   文章语言
  ///
  /// * [DateTime] startDate:
  ///   开始日期
  ///
  /// * [DateTime] endDate:
  ///   结束日期
  ///
  /// * [int] page:
  ///   页码
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [String] sort:
  ///   排序字段
  ///
  /// * [String] order:
  ///   排序方向
  Future<ArticleSearchResponse?> apiV1ArticlesSearchGet(String q, { String? channelId, String? category, String? language, DateTime? startDate, DateTime? endDate, int? page, int? limit, String? sort, String? order, }) async {
    final response = await apiV1ArticlesSearchGetWithHttpInfo(q,  channelId: channelId, category: category, language: language, startDate: startDate, endDate: endDate, page: page, limit: limit, sort: sort, order: order, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ArticleSearchResponse',) as ArticleSearchResponse;
    
    }
    return null;
  }

  /// 获取频道列表
  ///
  /// 获取所有频道的信息
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   页码
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [String] sourceId:
  ///   新闻源ID
  ///
  /// * [String] category:
  ///   频道分类
  ///
  /// * [String] language:
  ///   频道语言
  Future<Response> apiV1ChannelsGetWithHttpInfo({ int? page, int? limit, String? sourceId, String? category, String? language, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/channels';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (sourceId != null) {
      queryParams.addAll(_queryParams('', 'source_id', sourceId));
    }
    if (category != null) {
      queryParams.addAll(_queryParams('', 'category', category));
    }
    if (language != null) {
      queryParams.addAll(_queryParams('', 'language', language));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取频道列表
  ///
  /// 获取所有频道的信息
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   页码
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [String] sourceId:
  ///   新闻源ID
  ///
  /// * [String] category:
  ///   频道分类
  ///
  /// * [String] language:
  ///   频道语言
  Future<ChannelListResponse?> apiV1ChannelsGet({ int? page, int? limit, String? sourceId, String? category, String? language, }) async {
    final response = await apiV1ChannelsGetWithHttpInfo( page: page, limit: limit, sourceId: sourceId, category: category, language: language, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ChannelListResponse',) as ChannelListResponse;
    
    }
    return null;
  }

  /// 获取单个频道
  ///
  /// 根据频道ID获取详细信息
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   频道ID
  Future<Response> apiV1ChannelsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/channels/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取单个频道
  ///
  /// 根据频道ID获取详细信息
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   频道ID
  Future<ChannelResponse?> apiV1ChannelsIdGet(String id,) async {
    final response = await apiV1ChannelsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ChannelResponse',) as ChannelResponse;
    
    }
    return null;
  }

  /// 提交用户行为反馈
  ///
  /// 记录用户的行为事件，用于个性化推荐  支持的事件类型： - view: 查看文章 - click: 点击文章 - like: 点赞文章 - share: 分享文章 - bookmark: 收藏文章 - follow: 关注频道/源 - block: 屏蔽内容 - search: 搜索行为 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [UserEventRequest] userEventRequest (required):
  Future<Response> apiV1FeedbackPostWithHttpInfo(UserEventRequest userEventRequest,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/feedback';

    // ignore: prefer_final_locals
    Object? postBody = userEventRequest;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 提交用户行为反馈
  ///
  /// 记录用户的行为事件，用于个性化推荐  支持的事件类型： - view: 查看文章 - click: 点击文章 - like: 点赞文章 - share: 分享文章 - bookmark: 收藏文章 - follow: 关注频道/源 - block: 屏蔽内容 - search: 搜索行为 
  ///
  /// Parameters:
  ///
  /// * [UserEventRequest] userEventRequest (required):
  Future<ApiV1FeedbackPost200Response?> apiV1FeedbackPost(UserEventRequest userEventRequest,) async {
    final response = await apiV1FeedbackPostWithHttpInfo(userEventRequest,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApiV1FeedbackPost200Response',) as ApiV1FeedbackPost200Response;
    
    }
    return null;
  }

  /// 获取支持的语言列表
  ///
  /// 获取系统支持的所有语言信息
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> apiV1LanguagesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/languages';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取支持的语言列表
  ///
  /// 获取系统支持的所有语言信息
  Future<ApiV1LanguagesGet200Response?> apiV1LanguagesGet() async {
    final response = await apiV1LanguagesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApiV1LanguagesGet200Response',) as ApiV1LanguagesGet200Response;
    
    }
    return null;
  }

  /// 获取支持的地域列表
  ///
  /// 获取系统支持的所有地域信息
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> apiV1RegionsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/regions';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取支持的地域列表
  ///
  /// 获取系统支持的所有地域信息
  Future<ApiV1RegionsGet200Response?> apiV1RegionsGet() async {
    final response = await apiV1RegionsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApiV1RegionsGet200Response',) as ApiV1RegionsGet200Response;
    
    }
    return null;
  }

  /// 获取新闻源列表
  ///
  /// 获取所有新闻源的信息
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   页码
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [String] category:
  ///   新闻源分类
  ///
  /// * [String] language:
  ///   新闻源语言
  ///
  /// * [String] country:
  ///   新闻源国家
  Future<Response> apiV1SourcesGetWithHttpInfo({ int? page, int? limit, String? category, String? language, String? country, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/sources';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (page != null) {
      queryParams.addAll(_queryParams('', 'page', page));
    }
    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (category != null) {
      queryParams.addAll(_queryParams('', 'category', category));
    }
    if (language != null) {
      queryParams.addAll(_queryParams('', 'language', language));
    }
    if (country != null) {
      queryParams.addAll(_queryParams('', 'country', country));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取新闻源列表
  ///
  /// 获取所有新闻源的信息
  ///
  /// Parameters:
  ///
  /// * [int] page:
  ///   页码
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [String] category:
  ///   新闻源分类
  ///
  /// * [String] language:
  ///   新闻源语言
  ///
  /// * [String] country:
  ///   新闻源国家
  Future<SourceListResponse?> apiV1SourcesGet({ int? page, int? limit, String? category, String? language, String? country, }) async {
    final response = await apiV1SourcesGetWithHttpInfo( page: page, limit: limit, category: category, language: language, country: country, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'SourceListResponse',) as SourceListResponse;
    
    }
    return null;
  }

  /// 获取单个新闻源
  ///
  /// 根据新闻源ID获取详细信息
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   新闻源ID
  Future<Response> apiV1SourcesIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/sources/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取单个新闻源
  ///
  /// 根据新闻源ID获取详细信息
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   新闻源ID
  Future<SourceResponse?> apiV1SourcesIdGet(String id,) async {
    final response = await apiV1SourcesIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'SourceResponse',) as SourceResponse;
    
    }
    return null;
  }

  /// 获取统计信息
  ///
  /// 获取系统的统计信息，包括文章数量、新闻源数量、频道数量等
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> apiV1StatsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/stats';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取统计信息
  ///
  /// 获取系统的统计信息，包括文章数量、新闻源数量、频道数量等
  Future<StatsResponse?> apiV1StatsGet() async {
    final response = await apiV1StatsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'StatsResponse',) as StatsResponse;
    
    }
    return null;
  }

  /// 获取用户个性化文章推荐
  ///
  /// 根据用户偏好获取个性化的文章推荐列表  支持以下参数： - limit: 每页数量 - offset: 偏移量 - include_translations: 是否包含翻译内容 - diversity: 多样性控制 
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   用户ID
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [int] offset:
  ///   偏移量
  ///
  /// * [bool] includeTranslations:
  ///   是否包含翻译内容
  ///
  /// * [String] diversity:
  ///   多样性控制
  Future<Response> apiV1UsersIdFeedGetWithHttpInfo(String id, { int? limit, int? offset, bool? includeTranslations, String? diversity, }) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users/{id}/feed'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (limit != null) {
      queryParams.addAll(_queryParams('', 'limit', limit));
    }
    if (offset != null) {
      queryParams.addAll(_queryParams('', 'offset', offset));
    }
    if (includeTranslations != null) {
      queryParams.addAll(_queryParams('', 'include_translations', includeTranslations));
    }
    if (diversity != null) {
      queryParams.addAll(_queryParams('', 'diversity', diversity));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取用户个性化文章推荐
  ///
  /// 根据用户偏好获取个性化的文章推荐列表  支持以下参数： - limit: 每页数量 - offset: 偏移量 - include_translations: 是否包含翻译内容 - diversity: 多样性控制 
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   用户ID
  ///
  /// * [int] limit:
  ///   每页数量
  ///
  /// * [int] offset:
  ///   偏移量
  ///
  /// * [bool] includeTranslations:
  ///   是否包含翻译内容
  ///
  /// * [String] diversity:
  ///   多样性控制
  Future<ApiV1UsersIdFeedGet200Response?> apiV1UsersIdFeedGet(String id, { int? limit, int? offset, bool? includeTranslations, String? diversity, }) async {
    final response = await apiV1UsersIdFeedGetWithHttpInfo(id,  limit: limit, offset: offset, includeTranslations: includeTranslations, diversity: diversity, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'ApiV1UsersIdFeedGet200Response',) as ApiV1UsersIdFeedGet200Response;
    
    }
    return null;
  }

  /// 获取用户偏好设置
  ///
  /// 获取指定用户的偏好设置，包括语言、翻译模式、地域等
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   用户ID
  Future<Response> apiV1UsersIdPreferencesGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users/{id}/preferences'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 获取用户偏好设置
  ///
  /// 获取指定用户的偏好设置，包括语言、翻译模式、地域等
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   用户ID
  Future<UserPreferences?> apiV1UsersIdPreferencesGet(String id,) async {
    final response = await apiV1UsersIdPreferencesGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'UserPreferences',) as UserPreferences;
    
    }
    return null;
  }

  /// 更新用户偏好设置
  ///
  /// 更新指定用户的偏好设置
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   用户ID
  ///
  /// * [UserPreferencesUpdate] userPreferencesUpdate (required):
  Future<Response> apiV1UsersIdPreferencesPutWithHttpInfo(String id, UserPreferencesUpdate userPreferencesUpdate,) async {
    // ignore: prefer_const_declarations
    final path = r'/api/v1/users/{id}/preferences'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = userPreferencesUpdate;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 更新用户偏好设置
  ///
  /// 更新指定用户的偏好设置
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   用户ID
  ///
  /// * [UserPreferencesUpdate] userPreferencesUpdate (required):
  Future<UserPreferences?> apiV1UsersIdPreferencesPut(String id, UserPreferencesUpdate userPreferencesUpdate,) async {
    final response = await apiV1UsersIdPreferencesPutWithHttpInfo(id, userPreferencesUpdate,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'UserPreferences',) as UserPreferences;
    
    }
    return null;
  }

  /// 健康检查
  ///
  /// 检查API服务的健康状态
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> healthGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/health';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// 健康检查
  ///
  /// 检查API服务的健康状态
  Future<HealthGet200Response?> healthGet() async {
    final response = await healthGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'HealthGet200Response',) as HealthGet200Response;
    
    }
    return null;
  }

  /// Prometheus指标
  ///
  /// 获取Prometheus格式的系统指标数据
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> metricsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/metrics';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Prometheus指标
  ///
  /// 获取Prometheus格式的系统指标数据
  Future<String?> metricsGet() async {
    final response = await metricsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'String',) as String;
    
    }
    return null;
  }
}
