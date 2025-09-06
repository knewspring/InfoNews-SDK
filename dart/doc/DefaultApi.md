# infonews_sdk.api.DefaultApi

## Load the API package
```dart
import 'package:infonews_sdk/api.dart';
```

All URIs are relative to *http://localhost:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiV1ArticlesGet**](DefaultApi.md#apiv1articlesget) | **GET** /api/v1/articles | 获取文章列表
[**apiV1ArticlesIdGet**](DefaultApi.md#apiv1articlesidget) | **GET** /api/v1/articles/{id} | 获取单篇文章
[**apiV1ArticlesIdTranslatePost**](DefaultApi.md#apiv1articlesidtranslatepost) | **POST** /api/v1/articles/{id}/translate | 翻译文章
[**apiV1ArticlesIdTranslationsGet**](DefaultApi.md#apiv1articlesidtranslationsget) | **GET** /api/v1/articles/{id}/translations | 获取文章翻译列表
[**apiV1ArticlesSearchGet**](DefaultApi.md#apiv1articlessearchget) | **GET** /api/v1/articles/search | 搜索文章
[**apiV1ChannelsGet**](DefaultApi.md#apiv1channelsget) | **GET** /api/v1/channels | 获取频道列表
[**apiV1ChannelsIdGet**](DefaultApi.md#apiv1channelsidget) | **GET** /api/v1/channels/{id} | 获取单个频道
[**apiV1FeedbackPost**](DefaultApi.md#apiv1feedbackpost) | **POST** /api/v1/feedback | 提交用户行为反馈
[**apiV1LanguagesGet**](DefaultApi.md#apiv1languagesget) | **GET** /api/v1/languages | 获取支持的语言列表
[**apiV1RegionsGet**](DefaultApi.md#apiv1regionsget) | **GET** /api/v1/regions | 获取支持的地域列表
[**apiV1SourcesGet**](DefaultApi.md#apiv1sourcesget) | **GET** /api/v1/sources | 获取新闻源列表
[**apiV1SourcesIdGet**](DefaultApi.md#apiv1sourcesidget) | **GET** /api/v1/sources/{id} | 获取单个新闻源
[**apiV1StatsGet**](DefaultApi.md#apiv1statsget) | **GET** /api/v1/stats | 获取统计信息
[**apiV1UsersIdFeedGet**](DefaultApi.md#apiv1usersidfeedget) | **GET** /api/v1/users/{id}/feed | 获取用户个性化文章推荐
[**apiV1UsersIdPreferencesGet**](DefaultApi.md#apiv1usersidpreferencesget) | **GET** /api/v1/users/{id}/preferences | 获取用户偏好设置
[**apiV1UsersIdPreferencesPut**](DefaultApi.md#apiv1usersidpreferencesput) | **PUT** /api/v1/users/{id}/preferences | 更新用户偏好设置
[**healthGet**](DefaultApi.md#healthget) | **GET** /health | 健康检查
[**metricsGet**](DefaultApi.md#metricsget) | **GET** /metrics | Prometheus指标


# **apiV1ArticlesGet**
> ArticleListResponse apiV1ArticlesGet(page, limit, channelId, category, language, sort, order)

获取文章列表

获取新闻文章列表，支持分页、筛选和排序。  支持以下筛选条件： - channel_id: 按频道筛选 - category: 按分类筛选   - language: 按语言筛选 - page: 页码（默认1） - limit: 每页数量（默认20，最大100） 

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final page = 56; // int | 页码
final limit = 56; // int | 每页数量
final channelId = channelId_example; // String | 频道ID
final category = category_example; // String | 文章分类
final language = language_example; // String | 文章语言
final sort = sort_example; // String | 排序字段
final order = order_example; // String | 排序方向

try {
    final result = api_instance.apiV1ArticlesGet(page, limit, channelId, category, language, sort, order);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1ArticlesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| 页码 | [optional] [default to 1]
 **limit** | **int**| 每页数量 | [optional] [default to 20]
 **channelId** | **String**| 频道ID | [optional] 
 **category** | **String**| 文章分类 | [optional] 
 **language** | **String**| 文章语言 | [optional] 
 **sort** | **String**| 排序字段 | [optional] [default to 'published_at']
 **order** | **String**| 排序方向 | [optional] [default to 'desc']

### Return type

[**ArticleListResponse**](ArticleListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ArticlesIdGet**
> ArticleResponse apiV1ArticlesIdGet(id)

获取单篇文章

根据文章ID获取单篇文章的详细信息

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final id = id_example; // String | 文章ID

try {
    final result = api_instance.apiV1ArticlesIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1ArticlesIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| 文章ID | 

### Return type

[**ArticleResponse**](ArticleResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ArticlesIdTranslatePost**
> ApiV1ArticlesIdTranslatePost202Response apiV1ArticlesIdTranslatePost(id, apiV1ArticlesIdTranslatePostRequest)

翻译文章

将文章翻译为指定语言  支持以下翻译模式： - title_only: 仅翻译标题 - content_only: 仅翻译内容 - full: 完整翻译（标题+内容+摘要） 

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 文章ID
final apiV1ArticlesIdTranslatePostRequest = ApiV1ArticlesIdTranslatePostRequest(); // ApiV1ArticlesIdTranslatePostRequest | 

try {
    final result = api_instance.apiV1ArticlesIdTranslatePost(id, apiV1ArticlesIdTranslatePostRequest);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1ArticlesIdTranslatePost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| 文章ID | 
 **apiV1ArticlesIdTranslatePostRequest** | [**ApiV1ArticlesIdTranslatePostRequest**](ApiV1ArticlesIdTranslatePostRequest.md)|  | 

### Return type

[**ApiV1ArticlesIdTranslatePost202Response**](ApiV1ArticlesIdTranslatePost202Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ArticlesIdTranslationsGet**
> ApiV1ArticlesIdTranslationsGet200Response apiV1ArticlesIdTranslationsGet(id)

获取文章翻译列表

获取指定文章的所有可用翻译版本

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 文章ID

try {
    final result = api_instance.apiV1ArticlesIdTranslationsGet(id);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1ArticlesIdTranslationsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| 文章ID | 

### Return type

[**ApiV1ArticlesIdTranslationsGet200Response**](ApiV1ArticlesIdTranslationsGet200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ArticlesSearchGet**
> ArticleSearchResponse apiV1ArticlesSearchGet(q, channelId, category, language, startDate, endDate, page, limit, sort, order)

搜索文章

使用全文搜索功能搜索文章。  支持以下搜索参数： - q: 搜索关键词 - channel_id: 按频道筛选 - category: 按分类筛选 - language: 按语言筛选 - start_date: 开始日期（YYYY-MM-DD） - end_date: 结束日期（YYYY-MM-DD） - page: 页码 - limit: 每页数量 

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final q = q_example; // String | 搜索关键词
final channelId = channelId_example; // String | 频道ID
final category = category_example; // String | 文章分类
final language = language_example; // String | 文章语言
final startDate = 2013-10-20; // DateTime | 开始日期
final endDate = 2013-10-20; // DateTime | 结束日期
final page = 56; // int | 页码
final limit = 56; // int | 每页数量
final sort = sort_example; // String | 排序字段
final order = order_example; // String | 排序方向

try {
    final result = api_instance.apiV1ArticlesSearchGet(q, channelId, category, language, startDate, endDate, page, limit, sort, order);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1ArticlesSearchGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String**| 搜索关键词 | 
 **channelId** | **String**| 频道ID | [optional] 
 **category** | **String**| 文章分类 | [optional] 
 **language** | **String**| 文章语言 | [optional] 
 **startDate** | **DateTime**| 开始日期 | [optional] 
 **endDate** | **DateTime**| 结束日期 | [optional] 
 **page** | **int**| 页码 | [optional] [default to 1]
 **limit** | **int**| 每页数量 | [optional] [default to 20]
 **sort** | **String**| 排序字段 | [optional] [default to 'relevance']
 **order** | **String**| 排序方向 | [optional] [default to 'desc']

### Return type

[**ArticleSearchResponse**](ArticleSearchResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ChannelsGet**
> ChannelListResponse apiV1ChannelsGet(page, limit, sourceId, category, language)

获取频道列表

获取所有频道的信息

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final page = 56; // int | 页码
final limit = 56; // int | 每页数量
final sourceId = sourceId_example; // String | 新闻源ID
final category = category_example; // String | 频道分类
final language = language_example; // String | 频道语言

try {
    final result = api_instance.apiV1ChannelsGet(page, limit, sourceId, category, language);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1ChannelsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| 页码 | [optional] [default to 1]
 **limit** | **int**| 每页数量 | [optional] [default to 20]
 **sourceId** | **String**| 新闻源ID | [optional] 
 **category** | **String**| 频道分类 | [optional] 
 **language** | **String**| 频道语言 | [optional] 

### Return type

[**ChannelListResponse**](ChannelListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ChannelsIdGet**
> ChannelResponse apiV1ChannelsIdGet(id)

获取单个频道

根据频道ID获取详细信息

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final id = id_example; // String | 频道ID

try {
    final result = api_instance.apiV1ChannelsIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1ChannelsIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| 频道ID | 

### Return type

[**ChannelResponse**](ChannelResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1FeedbackPost**
> ApiV1FeedbackPost200Response apiV1FeedbackPost(userEventRequest)

提交用户行为反馈

记录用户的行为事件，用于个性化推荐  支持的事件类型： - view: 查看文章 - click: 点击文章 - like: 点赞文章 - share: 分享文章 - bookmark: 收藏文章 - follow: 关注频道/源 - block: 屏蔽内容 - search: 搜索行为 

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final userEventRequest = UserEventRequest(); // UserEventRequest | 

try {
    final result = api_instance.apiV1FeedbackPost(userEventRequest);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1FeedbackPost: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userEventRequest** | [**UserEventRequest**](UserEventRequest.md)|  | 

### Return type

[**ApiV1FeedbackPost200Response**](ApiV1FeedbackPost200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1LanguagesGet**
> ApiV1LanguagesGet200Response apiV1LanguagesGet()

获取支持的语言列表

获取系统支持的所有语言信息

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();

try {
    final result = api_instance.apiV1LanguagesGet();
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1LanguagesGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ApiV1LanguagesGet200Response**](ApiV1LanguagesGet200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1RegionsGet**
> ApiV1RegionsGet200Response apiV1RegionsGet()

获取支持的地域列表

获取系统支持的所有地域信息

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();

try {
    final result = api_instance.apiV1RegionsGet();
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1RegionsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ApiV1RegionsGet200Response**](ApiV1RegionsGet200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1SourcesGet**
> SourceListResponse apiV1SourcesGet(page, limit, category, language, country)

获取新闻源列表

获取所有新闻源的信息

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final page = 56; // int | 页码
final limit = 56; // int | 每页数量
final category = category_example; // String | 新闻源分类
final language = language_example; // String | 新闻源语言
final country = country_example; // String | 新闻源国家

try {
    final result = api_instance.apiV1SourcesGet(page, limit, category, language, country);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1SourcesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**| 页码 | [optional] [default to 1]
 **limit** | **int**| 每页数量 | [optional] [default to 20]
 **category** | **String**| 新闻源分类 | [optional] 
 **language** | **String**| 新闻源语言 | [optional] 
 **country** | **String**| 新闻源国家 | [optional] 

### Return type

[**SourceListResponse**](SourceListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1SourcesIdGet**
> SourceResponse apiV1SourcesIdGet(id)

获取单个新闻源

根据新闻源ID获取详细信息

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final id = id_example; // String | 新闻源ID

try {
    final result = api_instance.apiV1SourcesIdGet(id);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1SourcesIdGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| 新闻源ID | 

### Return type

[**SourceResponse**](SourceResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1StatsGet**
> StatsResponse apiV1StatsGet()

获取统计信息

获取系统的统计信息，包括文章数量、新闻源数量、频道数量等

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();

try {
    final result = api_instance.apiV1StatsGet();
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1StatsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**StatsResponse**](StatsResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1UsersIdFeedGet**
> ApiV1UsersIdFeedGet200Response apiV1UsersIdFeedGet(id, limit, offset, includeTranslations, diversity)

获取用户个性化文章推荐

根据用户偏好获取个性化的文章推荐列表  支持以下参数： - limit: 每页数量 - offset: 偏移量 - include_translations: 是否包含翻译内容 - diversity: 多样性控制 

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 用户ID
final limit = 56; // int | 每页数量
final offset = 56; // int | 偏移量
final includeTranslations = true; // bool | 是否包含翻译内容
final diversity = diversity_example; // String | 多样性控制

try {
    final result = api_instance.apiV1UsersIdFeedGet(id, limit, offset, includeTranslations, diversity);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1UsersIdFeedGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| 用户ID | 
 **limit** | **int**| 每页数量 | [optional] [default to 20]
 **offset** | **int**| 偏移量 | [optional] [default to 0]
 **includeTranslations** | **bool**| 是否包含翻译内容 | [optional] [default to true]
 **diversity** | **String**| 多样性控制 | [optional] [default to 'medium']

### Return type

[**ApiV1UsersIdFeedGet200Response**](ApiV1UsersIdFeedGet200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1UsersIdPreferencesGet**
> UserPreferences apiV1UsersIdPreferencesGet(id)

获取用户偏好设置

获取指定用户的偏好设置，包括语言、翻译模式、地域等

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 用户ID

try {
    final result = api_instance.apiV1UsersIdPreferencesGet(id);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1UsersIdPreferencesGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| 用户ID | 

### Return type

[**UserPreferences**](UserPreferences.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1UsersIdPreferencesPut**
> UserPreferences apiV1UsersIdPreferencesPut(id, userPreferencesUpdate)

更新用户偏好设置

更新指定用户的偏好设置

### Example
```dart
import 'package:infonews_sdk/api.dart';
// TODO Configure API key authorization: ApiKeyAuth
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKey = 'YOUR_API_KEY';
// uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//defaultApiClient.getAuthentication<ApiKeyAuth>('ApiKeyAuth').apiKeyPrefix = 'Bearer';

final api_instance = DefaultApi();
final id = 38400000-8cf0-11bd-b23e-10b96e4ef00d; // String | 用户ID
final userPreferencesUpdate = UserPreferencesUpdate(); // UserPreferencesUpdate | 

try {
    final result = api_instance.apiV1UsersIdPreferencesPut(id, userPreferencesUpdate);
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->apiV1UsersIdPreferencesPut: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String**| 用户ID | 
 **userPreferencesUpdate** | [**UserPreferencesUpdate**](UserPreferencesUpdate.md)|  | 

### Return type

[**UserPreferences**](UserPreferences.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **healthGet**
> HealthGet200Response healthGet()

健康检查

检查API服务的健康状态

### Example
```dart
import 'package:infonews_sdk/api.dart';

final api_instance = DefaultApi();

try {
    final result = api_instance.healthGet();
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->healthGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**HealthGet200Response**](HealthGet200Response.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **metricsGet**
> String metricsGet()

Prometheus指标

获取Prometheus格式的系统指标数据

### Example
```dart
import 'package:infonews_sdk/api.dart';

final api_instance = DefaultApi();

try {
    final result = api_instance.metricsGet();
    print(result);
} catch (e) {
    print('Exception when calling DefaultApi->metricsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

