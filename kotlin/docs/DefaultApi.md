# DefaultApi

All URIs are relative to *http://localhost:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiV1ArticlesGet**](DefaultApi.md#apiV1ArticlesGet) | **GET** /api/v1/articles | 获取文章列表
[**apiV1ArticlesIdGet**](DefaultApi.md#apiV1ArticlesIdGet) | **GET** /api/v1/articles/{id} | 获取单篇文章
[**apiV1ArticlesIdTranslatePost**](DefaultApi.md#apiV1ArticlesIdTranslatePost) | **POST** /api/v1/articles/{id}/translate | 翻译文章
[**apiV1ArticlesIdTranslationsGet**](DefaultApi.md#apiV1ArticlesIdTranslationsGet) | **GET** /api/v1/articles/{id}/translations | 获取文章翻译列表
[**apiV1ArticlesSearchGet**](DefaultApi.md#apiV1ArticlesSearchGet) | **GET** /api/v1/articles/search | 搜索文章
[**apiV1ChannelsGet**](DefaultApi.md#apiV1ChannelsGet) | **GET** /api/v1/channels | 获取频道列表
[**apiV1ChannelsIdGet**](DefaultApi.md#apiV1ChannelsIdGet) | **GET** /api/v1/channels/{id} | 获取单个频道
[**apiV1FeedbackPost**](DefaultApi.md#apiV1FeedbackPost) | **POST** /api/v1/feedback | 提交用户行为反馈
[**apiV1LanguagesGet**](DefaultApi.md#apiV1LanguagesGet) | **GET** /api/v1/languages | 获取支持的语言列表
[**apiV1RegionsGet**](DefaultApi.md#apiV1RegionsGet) | **GET** /api/v1/regions | 获取支持的地域列表
[**apiV1SourcesGet**](DefaultApi.md#apiV1SourcesGet) | **GET** /api/v1/sources | 获取新闻源列表
[**apiV1SourcesIdGet**](DefaultApi.md#apiV1SourcesIdGet) | **GET** /api/v1/sources/{id} | 获取单个新闻源
[**apiV1StatsGet**](DefaultApi.md#apiV1StatsGet) | **GET** /api/v1/stats | 获取统计信息
[**apiV1UsersIdFeedGet**](DefaultApi.md#apiV1UsersIdFeedGet) | **GET** /api/v1/users/{id}/feed | 获取用户个性化文章推荐
[**apiV1UsersIdPreferencesGet**](DefaultApi.md#apiV1UsersIdPreferencesGet) | **GET** /api/v1/users/{id}/preferences | 获取用户偏好设置
[**apiV1UsersIdPreferencesPut**](DefaultApi.md#apiV1UsersIdPreferencesPut) | **PUT** /api/v1/users/{id}/preferences | 更新用户偏好设置
[**healthGet**](DefaultApi.md#healthGet) | **GET** /health | 健康检查
[**metricsGet**](DefaultApi.md#metricsGet) | **GET** /metrics | Prometheus指标


<a id="apiV1ArticlesGet"></a>
# **apiV1ArticlesGet**
> ArticleListResponse apiV1ArticlesGet(page, limit, channelId, category, language, sort, order)

获取文章列表

获取新闻文章列表，支持分页、筛选和排序。  支持以下筛选条件： - channel_id: 按频道筛选 - category: 按分类筛选   - language: 按语言筛选 - page: 页码（默认1） - limit: 每页数量（默认20，最大100） 

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val page : kotlin.Int = 56 // kotlin.Int | 页码
val limit : kotlin.Int = 56 // kotlin.Int | 每页数量
val channelId : kotlin.String = channelId_example // kotlin.String | 频道ID
val category : kotlin.String = category_example // kotlin.String | 文章分类
val language : kotlin.String = language_example // kotlin.String | 文章语言
val sort : kotlin.String = sort_example // kotlin.String | 排序字段
val order : kotlin.String = order_example // kotlin.String | 排序方向
try {
    val result : ArticleListResponse = apiInstance.apiV1ArticlesGet(page, limit, channelId, category, language, sort, order)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1ArticlesGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1ArticlesGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **kotlin.Int**| 页码 | [optional] [default to 1]
 **limit** | **kotlin.Int**| 每页数量 | [optional] [default to 20]
 **channelId** | **kotlin.String**| 频道ID | [optional]
 **category** | **kotlin.String**| 文章分类 | [optional]
 **language** | **kotlin.String**| 文章语言 | [optional]
 **sort** | **kotlin.String**| 排序字段 | [optional] [default to published_at] [enum: published_at, created_at, title]
 **order** | **kotlin.String**| 排序方向 | [optional] [default to desc] [enum: asc, desc]

### Return type

[**ArticleListResponse**](ArticleListResponse.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1ArticlesIdGet"></a>
# **apiV1ArticlesIdGet**
> ArticleResponse apiV1ArticlesIdGet(id)

获取单篇文章

根据文章ID获取单篇文章的详细信息

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val id : kotlin.String = id_example // kotlin.String | 文章ID
try {
    val result : ArticleResponse = apiInstance.apiV1ArticlesIdGet(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1ArticlesIdGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1ArticlesIdGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **kotlin.String**| 文章ID |

### Return type

[**ArticleResponse**](ArticleResponse.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1ArticlesIdTranslatePost"></a>
# **apiV1ArticlesIdTranslatePost**
> ApiV1ArticlesIdTranslatePost202Response apiV1ArticlesIdTranslatePost(id, apiV1ArticlesIdTranslatePostRequest)

翻译文章

将文章翻译为指定语言  支持以下翻译模式： - title_only: 仅翻译标题 - content_only: 仅翻译内容 - full: 完整翻译（标题+内容+摘要） 

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val id : java.util.UUID = 38400000-8cf0-11bd-b23e-10b96e4ef00d // java.util.UUID | 文章ID
val apiV1ArticlesIdTranslatePostRequest : ApiV1ArticlesIdTranslatePostRequest =  // ApiV1ArticlesIdTranslatePostRequest | 
try {
    val result : ApiV1ArticlesIdTranslatePost202Response = apiInstance.apiV1ArticlesIdTranslatePost(id, apiV1ArticlesIdTranslatePostRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1ArticlesIdTranslatePost")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1ArticlesIdTranslatePost")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **java.util.UUID**| 文章ID |
 **apiV1ArticlesIdTranslatePostRequest** | [**ApiV1ArticlesIdTranslatePostRequest**](ApiV1ArticlesIdTranslatePostRequest.md)|  |

### Return type

[**ApiV1ArticlesIdTranslatePost202Response**](ApiV1ArticlesIdTranslatePost202Response.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="apiV1ArticlesIdTranslationsGet"></a>
# **apiV1ArticlesIdTranslationsGet**
> ApiV1ArticlesIdTranslationsGet200Response apiV1ArticlesIdTranslationsGet(id)

获取文章翻译列表

获取指定文章的所有可用翻译版本

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val id : java.util.UUID = 38400000-8cf0-11bd-b23e-10b96e4ef00d // java.util.UUID | 文章ID
try {
    val result : ApiV1ArticlesIdTranslationsGet200Response = apiInstance.apiV1ArticlesIdTranslationsGet(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1ArticlesIdTranslationsGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1ArticlesIdTranslationsGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **java.util.UUID**| 文章ID |

### Return type

[**ApiV1ArticlesIdTranslationsGet200Response**](ApiV1ArticlesIdTranslationsGet200Response.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1ArticlesSearchGet"></a>
# **apiV1ArticlesSearchGet**
> ArticleSearchResponse apiV1ArticlesSearchGet(q, channelId, category, language, startDate, endDate, page, limit, sort, order)

搜索文章

使用全文搜索功能搜索文章。  支持以下搜索参数： - q: 搜索关键词 - channel_id: 按频道筛选 - category: 按分类筛选 - language: 按语言筛选 - start_date: 开始日期（YYYY-MM-DD） - end_date: 结束日期（YYYY-MM-DD） - page: 页码 - limit: 每页数量 

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val q : kotlin.String = q_example // kotlin.String | 搜索关键词
val channelId : kotlin.String = channelId_example // kotlin.String | 频道ID
val category : kotlin.String = category_example // kotlin.String | 文章分类
val language : kotlin.String = language_example // kotlin.String | 文章语言
val startDate : java.time.LocalDate = 2013-10-20 // java.time.LocalDate | 开始日期
val endDate : java.time.LocalDate = 2013-10-20 // java.time.LocalDate | 结束日期
val page : kotlin.Int = 56 // kotlin.Int | 页码
val limit : kotlin.Int = 56 // kotlin.Int | 每页数量
val sort : kotlin.String = sort_example // kotlin.String | 排序字段
val order : kotlin.String = order_example // kotlin.String | 排序方向
try {
    val result : ArticleSearchResponse = apiInstance.apiV1ArticlesSearchGet(q, channelId, category, language, startDate, endDate, page, limit, sort, order)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1ArticlesSearchGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1ArticlesSearchGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **kotlin.String**| 搜索关键词 |
 **channelId** | **kotlin.String**| 频道ID | [optional]
 **category** | **kotlin.String**| 文章分类 | [optional]
 **language** | **kotlin.String**| 文章语言 | [optional]
 **startDate** | **java.time.LocalDate**| 开始日期 | [optional]
 **endDate** | **java.time.LocalDate**| 结束日期 | [optional]
 **page** | **kotlin.Int**| 页码 | [optional] [default to 1]
 **limit** | **kotlin.Int**| 每页数量 | [optional] [default to 20]
 **sort** | **kotlin.String**| 排序字段 | [optional] [default to relevance] [enum: relevance, published_at, created_at]
 **order** | **kotlin.String**| 排序方向 | [optional] [default to desc] [enum: asc, desc]

### Return type

[**ArticleSearchResponse**](ArticleSearchResponse.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1ChannelsGet"></a>
# **apiV1ChannelsGet**
> ChannelListResponse apiV1ChannelsGet(page, limit, sourceId, category, language)

获取频道列表

获取所有频道的信息

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val page : kotlin.Int = 56 // kotlin.Int | 页码
val limit : kotlin.Int = 56 // kotlin.Int | 每页数量
val sourceId : kotlin.String = sourceId_example // kotlin.String | 新闻源ID
val category : kotlin.String = category_example // kotlin.String | 频道分类
val language : kotlin.String = language_example // kotlin.String | 频道语言
try {
    val result : ChannelListResponse = apiInstance.apiV1ChannelsGet(page, limit, sourceId, category, language)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1ChannelsGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1ChannelsGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **kotlin.Int**| 页码 | [optional] [default to 1]
 **limit** | **kotlin.Int**| 每页数量 | [optional] [default to 20]
 **sourceId** | **kotlin.String**| 新闻源ID | [optional]
 **category** | **kotlin.String**| 频道分类 | [optional]
 **language** | **kotlin.String**| 频道语言 | [optional]

### Return type

[**ChannelListResponse**](ChannelListResponse.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1ChannelsIdGet"></a>
# **apiV1ChannelsIdGet**
> ChannelResponse apiV1ChannelsIdGet(id)

获取单个频道

根据频道ID获取详细信息

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val id : kotlin.String = id_example // kotlin.String | 频道ID
try {
    val result : ChannelResponse = apiInstance.apiV1ChannelsIdGet(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1ChannelsIdGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1ChannelsIdGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **kotlin.String**| 频道ID |

### Return type

[**ChannelResponse**](ChannelResponse.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1FeedbackPost"></a>
# **apiV1FeedbackPost**
> ApiV1FeedbackPost200Response apiV1FeedbackPost(userEventRequest)

提交用户行为反馈

记录用户的行为事件，用于个性化推荐  支持的事件类型： - view: 查看文章 - click: 点击文章 - like: 点赞文章 - share: 分享文章 - bookmark: 收藏文章 - follow: 关注频道/源 - block: 屏蔽内容 - search: 搜索行为 

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val userEventRequest : UserEventRequest =  // UserEventRequest | 
try {
    val result : ApiV1FeedbackPost200Response = apiInstance.apiV1FeedbackPost(userEventRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1FeedbackPost")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1FeedbackPost")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userEventRequest** | [**UserEventRequest**](UserEventRequest.md)|  |

### Return type

[**ApiV1FeedbackPost200Response**](ApiV1FeedbackPost200Response.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="apiV1LanguagesGet"></a>
# **apiV1LanguagesGet**
> ApiV1LanguagesGet200Response apiV1LanguagesGet()

获取支持的语言列表

获取系统支持的所有语言信息

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
try {
    val result : ApiV1LanguagesGet200Response = apiInstance.apiV1LanguagesGet()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1LanguagesGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1LanguagesGet")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ApiV1LanguagesGet200Response**](ApiV1LanguagesGet200Response.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1RegionsGet"></a>
# **apiV1RegionsGet**
> ApiV1RegionsGet200Response apiV1RegionsGet()

获取支持的地域列表

获取系统支持的所有地域信息

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
try {
    val result : ApiV1RegionsGet200Response = apiInstance.apiV1RegionsGet()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1RegionsGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1RegionsGet")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**ApiV1RegionsGet200Response**](ApiV1RegionsGet200Response.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1SourcesGet"></a>
# **apiV1SourcesGet**
> SourceListResponse apiV1SourcesGet(page, limit, category, language, country)

获取新闻源列表

获取所有新闻源的信息

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val page : kotlin.Int = 56 // kotlin.Int | 页码
val limit : kotlin.Int = 56 // kotlin.Int | 每页数量
val category : kotlin.String = category_example // kotlin.String | 新闻源分类
val language : kotlin.String = language_example // kotlin.String | 新闻源语言
val country : kotlin.String = country_example // kotlin.String | 新闻源国家
try {
    val result : SourceListResponse = apiInstance.apiV1SourcesGet(page, limit, category, language, country)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1SourcesGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1SourcesGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **kotlin.Int**| 页码 | [optional] [default to 1]
 **limit** | **kotlin.Int**| 每页数量 | [optional] [default to 20]
 **category** | **kotlin.String**| 新闻源分类 | [optional]
 **language** | **kotlin.String**| 新闻源语言 | [optional]
 **country** | **kotlin.String**| 新闻源国家 | [optional]

### Return type

[**SourceListResponse**](SourceListResponse.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1SourcesIdGet"></a>
# **apiV1SourcesIdGet**
> SourceResponse apiV1SourcesIdGet(id)

获取单个新闻源

根据新闻源ID获取详细信息

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val id : kotlin.String = id_example // kotlin.String | 新闻源ID
try {
    val result : SourceResponse = apiInstance.apiV1SourcesIdGet(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1SourcesIdGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1SourcesIdGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **kotlin.String**| 新闻源ID |

### Return type

[**SourceResponse**](SourceResponse.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1StatsGet"></a>
# **apiV1StatsGet**
> StatsResponse apiV1StatsGet()

获取统计信息

获取系统的统计信息，包括文章数量、新闻源数量、频道数量等

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
try {
    val result : StatsResponse = apiInstance.apiV1StatsGet()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1StatsGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1StatsGet")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**StatsResponse**](StatsResponse.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1UsersIdFeedGet"></a>
# **apiV1UsersIdFeedGet**
> ApiV1UsersIdFeedGet200Response apiV1UsersIdFeedGet(id, limit, offset, includeTranslations, diversity)

获取用户个性化文章推荐

根据用户偏好获取个性化的文章推荐列表  支持以下参数： - limit: 每页数量 - offset: 偏移量 - include_translations: 是否包含翻译内容 - diversity: 多样性控制 

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val id : java.util.UUID = 38400000-8cf0-11bd-b23e-10b96e4ef00d // java.util.UUID | 用户ID
val limit : kotlin.Int = 56 // kotlin.Int | 每页数量
val offset : kotlin.Int = 56 // kotlin.Int | 偏移量
val includeTranslations : kotlin.Boolean = true // kotlin.Boolean | 是否包含翻译内容
val diversity : kotlin.String = diversity_example // kotlin.String | 多样性控制
try {
    val result : ApiV1UsersIdFeedGet200Response = apiInstance.apiV1UsersIdFeedGet(id, limit, offset, includeTranslations, diversity)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1UsersIdFeedGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1UsersIdFeedGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **java.util.UUID**| 用户ID |
 **limit** | **kotlin.Int**| 每页数量 | [optional] [default to 20]
 **offset** | **kotlin.Int**| 偏移量 | [optional] [default to 0]
 **includeTranslations** | **kotlin.Boolean**| 是否包含翻译内容 | [optional] [default to true]
 **diversity** | **kotlin.String**| 多样性控制 | [optional] [default to medium] [enum: low, medium, high]

### Return type

[**ApiV1UsersIdFeedGet200Response**](ApiV1UsersIdFeedGet200Response.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1UsersIdPreferencesGet"></a>
# **apiV1UsersIdPreferencesGet**
> UserPreferences apiV1UsersIdPreferencesGet(id)

获取用户偏好设置

获取指定用户的偏好设置，包括语言、翻译模式、地域等

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val id : java.util.UUID = 38400000-8cf0-11bd-b23e-10b96e4ef00d // java.util.UUID | 用户ID
try {
    val result : UserPreferences = apiInstance.apiV1UsersIdPreferencesGet(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1UsersIdPreferencesGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1UsersIdPreferencesGet")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **java.util.UUID**| 用户ID |

### Return type

[**UserPreferences**](UserPreferences.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="apiV1UsersIdPreferencesPut"></a>
# **apiV1UsersIdPreferencesPut**
> UserPreferences apiV1UsersIdPreferencesPut(id, userPreferencesUpdate)

更新用户偏好设置

更新指定用户的偏好设置

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
val id : java.util.UUID = 38400000-8cf0-11bd-b23e-10b96e4ef00d // java.util.UUID | 用户ID
val userPreferencesUpdate : UserPreferencesUpdate =  // UserPreferencesUpdate | 
try {
    val result : UserPreferences = apiInstance.apiV1UsersIdPreferencesPut(id, userPreferencesUpdate)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#apiV1UsersIdPreferencesPut")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#apiV1UsersIdPreferencesPut")
    e.printStackTrace()
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **java.util.UUID**| 用户ID |
 **userPreferencesUpdate** | [**UserPreferencesUpdate**](UserPreferencesUpdate.md)|  |

### Return type

[**UserPreferences**](UserPreferences.md)

### Authorization


Configure ApiKeyAuth:
    ApiClient.apiKey["X-API-Key"] = ""
    ApiClient.apiKeyPrefix["X-API-Key"] = ""

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="healthGet"></a>
# **healthGet**
> HealthGet200Response healthGet()

健康检查

检查API服务的健康状态

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
try {
    val result : HealthGet200Response = apiInstance.healthGet()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#healthGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#healthGet")
    e.printStackTrace()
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

<a id="metricsGet"></a>
# **metricsGet**
> kotlin.String metricsGet()

Prometheus指标

获取Prometheus格式的系统指标数据

### Example
```kotlin
// Import classes:
//import com.infonews.sdk.infrastructure.*
//import com.infonews.sdk.models.*

val apiInstance = DefaultApi()
try {
    val result : kotlin.String = apiInstance.metricsGet()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling DefaultApi#metricsGet")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling DefaultApi#metricsGet")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**kotlin.String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

