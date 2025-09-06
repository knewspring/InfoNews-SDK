# DefaultAPI

All URIs are relative to *http://localhost:8080*

Method | HTTP request | Description
------------- | ------------- | -------------
[**apiV1ArticlesGet**](DefaultAPI.md#apiv1articlesget) | **GET** /api/v1/articles | 获取文章列表
[**apiV1ArticlesIdGet**](DefaultAPI.md#apiv1articlesidget) | **GET** /api/v1/articles/{id} | 获取单篇文章
[**apiV1ArticlesIdTranslatePost**](DefaultAPI.md#apiv1articlesidtranslatepost) | **POST** /api/v1/articles/{id}/translate | 翻译文章
[**apiV1ArticlesIdTranslationsGet**](DefaultAPI.md#apiv1articlesidtranslationsget) | **GET** /api/v1/articles/{id}/translations | 获取文章翻译列表
[**apiV1ArticlesSearchGet**](DefaultAPI.md#apiv1articlessearchget) | **GET** /api/v1/articles/search | 搜索文章
[**apiV1ChannelsGet**](DefaultAPI.md#apiv1channelsget) | **GET** /api/v1/channels | 获取频道列表
[**apiV1ChannelsIdGet**](DefaultAPI.md#apiv1channelsidget) | **GET** /api/v1/channels/{id} | 获取单个频道
[**apiV1FeedbackPost**](DefaultAPI.md#apiv1feedbackpost) | **POST** /api/v1/feedback | 提交用户行为反馈
[**apiV1LanguagesGet**](DefaultAPI.md#apiv1languagesget) | **GET** /api/v1/languages | 获取支持的语言列表
[**apiV1RegionsGet**](DefaultAPI.md#apiv1regionsget) | **GET** /api/v1/regions | 获取支持的地域列表
[**apiV1SourcesGet**](DefaultAPI.md#apiv1sourcesget) | **GET** /api/v1/sources | 获取新闻源列表
[**apiV1SourcesIdGet**](DefaultAPI.md#apiv1sourcesidget) | **GET** /api/v1/sources/{id} | 获取单个新闻源
[**apiV1StatsGet**](DefaultAPI.md#apiv1statsget) | **GET** /api/v1/stats | 获取统计信息
[**apiV1UsersIdFeedGet**](DefaultAPI.md#apiv1usersidfeedget) | **GET** /api/v1/users/{id}/feed | 获取用户个性化文章推荐
[**apiV1UsersIdPreferencesGet**](DefaultAPI.md#apiv1usersidpreferencesget) | **GET** /api/v1/users/{id}/preferences | 获取用户偏好设置
[**apiV1UsersIdPreferencesPut**](DefaultAPI.md#apiv1usersidpreferencesput) | **PUT** /api/v1/users/{id}/preferences | 更新用户偏好设置
[**healthGet**](DefaultAPI.md#healthget) | **GET** /health | 健康检查
[**metricsGet**](DefaultAPI.md#metricsget) | **GET** /metrics | Prometheus指标


# **apiV1ArticlesGet**
```swift
    open class func apiV1ArticlesGet(page: Int? = nil, limit: Int? = nil, channelId: String? = nil, category: String? = nil, language: String? = nil, sort: Sort_apiV1ArticlesGet? = nil, order: Order_apiV1ArticlesGet? = nil, completion: @escaping (_ data: ArticleListResponse?, _ error: Error?) -> Void)
```

获取文章列表

获取新闻文章列表，支持分页、筛选和排序。  支持以下筛选条件： - channel_id: 按频道筛选 - category: 按分类筛选   - language: 按语言筛选 - page: 页码（默认1） - limit: 每页数量（默认20，最大100） 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let page = 987 // Int | 页码 (optional) (default to 1)
let limit = 987 // Int | 每页数量 (optional) (default to 20)
let channelId = "channelId_example" // String | 频道ID (optional)
let category = "category_example" // String | 文章分类 (optional)
let language = "language_example" // String | 文章语言 (optional)
let sort = "sort_example" // String | 排序字段 (optional) (default to .publishedAt)
let order = "order_example" // String | 排序方向 (optional) (default to .desc)

// 获取文章列表
DefaultAPI.apiV1ArticlesGet(page: page, limit: limit, channelId: channelId, category: category, language: language, sort: sort, order: order) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **Int** | 页码 | [optional] [default to 1]
 **limit** | **Int** | 每页数量 | [optional] [default to 20]
 **channelId** | **String** | 频道ID | [optional] 
 **category** | **String** | 文章分类 | [optional] 
 **language** | **String** | 文章语言 | [optional] 
 **sort** | **String** | 排序字段 | [optional] [default to .publishedAt]
 **order** | **String** | 排序方向 | [optional] [default to .desc]

### Return type

[**ArticleListResponse**](ArticleListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ArticlesIdGet**
```swift
    open class func apiV1ArticlesIdGet(id: String, completion: @escaping (_ data: ArticleResponse?, _ error: Error?) -> Void)
```

获取单篇文章

根据文章ID获取单篇文章的详细信息

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let id = "id_example" // String | 文章ID

// 获取单篇文章
DefaultAPI.apiV1ArticlesIdGet(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | 文章ID | 

### Return type

[**ArticleResponse**](ArticleResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ArticlesIdTranslatePost**
```swift
    open class func apiV1ArticlesIdTranslatePost(id: UUID, apiV1ArticlesIdTranslatePostRequest: ApiV1ArticlesIdTranslatePostRequest, completion: @escaping (_ data: ApiV1ArticlesIdTranslatePost202Response?, _ error: Error?) -> Void)
```

翻译文章

将文章翻译为指定语言  支持以下翻译模式： - title_only: 仅翻译标题 - content_only: 仅翻译内容 - full: 完整翻译（标题+内容+摘要） 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let id = 987 // UUID | 文章ID
let apiV1ArticlesIdTranslatePostRequest = _api_v1_articles__id__translate_post_request(targetLanguage: "targetLanguage_example", translationMode: "translationMode_example", qualityPreference: "qualityPreference_example") // ApiV1ArticlesIdTranslatePostRequest | 

// 翻译文章
DefaultAPI.apiV1ArticlesIdTranslatePost(id: id, apiV1ArticlesIdTranslatePostRequest: apiV1ArticlesIdTranslatePostRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **UUID** | 文章ID | 
 **apiV1ArticlesIdTranslatePostRequest** | [**ApiV1ArticlesIdTranslatePostRequest**](ApiV1ArticlesIdTranslatePostRequest.md) |  | 

### Return type

[**ApiV1ArticlesIdTranslatePost202Response**](ApiV1ArticlesIdTranslatePost202Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ArticlesIdTranslationsGet**
```swift
    open class func apiV1ArticlesIdTranslationsGet(id: UUID, completion: @escaping (_ data: ApiV1ArticlesIdTranslationsGet200Response?, _ error: Error?) -> Void)
```

获取文章翻译列表

获取指定文章的所有可用翻译版本

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let id = 987 // UUID | 文章ID

// 获取文章翻译列表
DefaultAPI.apiV1ArticlesIdTranslationsGet(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **UUID** | 文章ID | 

### Return type

[**ApiV1ArticlesIdTranslationsGet200Response**](ApiV1ArticlesIdTranslationsGet200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ArticlesSearchGet**
```swift
    open class func apiV1ArticlesSearchGet(q: String, channelId: String? = nil, category: String? = nil, language: String? = nil, startDate: Date? = nil, endDate: Date? = nil, page: Int? = nil, limit: Int? = nil, sort: Sort_apiV1ArticlesSearchGet? = nil, order: Order_apiV1ArticlesSearchGet? = nil, completion: @escaping (_ data: ArticleSearchResponse?, _ error: Error?) -> Void)
```

搜索文章

使用全文搜索功能搜索文章。  支持以下搜索参数： - q: 搜索关键词 - channel_id: 按频道筛选 - category: 按分类筛选 - language: 按语言筛选 - start_date: 开始日期（YYYY-MM-DD） - end_date: 结束日期（YYYY-MM-DD） - page: 页码 - limit: 每页数量 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let q = "q_example" // String | 搜索关键词
let channelId = "channelId_example" // String | 频道ID (optional)
let category = "category_example" // String | 文章分类 (optional)
let language = "language_example" // String | 文章语言 (optional)
let startDate = Date() // Date | 开始日期 (optional)
let endDate = Date() // Date | 结束日期 (optional)
let page = 987 // Int | 页码 (optional) (default to 1)
let limit = 987 // Int | 每页数量 (optional) (default to 20)
let sort = "sort_example" // String | 排序字段 (optional) (default to .relevance)
let order = "order_example" // String | 排序方向 (optional) (default to .desc)

// 搜索文章
DefaultAPI.apiV1ArticlesSearchGet(q: q, channelId: channelId, category: category, language: language, startDate: startDate, endDate: endDate, page: page, limit: limit, sort: sort, order: order) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String** | 搜索关键词 | 
 **channelId** | **String** | 频道ID | [optional] 
 **category** | **String** | 文章分类 | [optional] 
 **language** | **String** | 文章语言 | [optional] 
 **startDate** | **Date** | 开始日期 | [optional] 
 **endDate** | **Date** | 结束日期 | [optional] 
 **page** | **Int** | 页码 | [optional] [default to 1]
 **limit** | **Int** | 每页数量 | [optional] [default to 20]
 **sort** | **String** | 排序字段 | [optional] [default to .relevance]
 **order** | **String** | 排序方向 | [optional] [default to .desc]

### Return type

[**ArticleSearchResponse**](ArticleSearchResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ChannelsGet**
```swift
    open class func apiV1ChannelsGet(page: Int? = nil, limit: Int? = nil, sourceId: String? = nil, category: String? = nil, language: String? = nil, completion: @escaping (_ data: ChannelListResponse?, _ error: Error?) -> Void)
```

获取频道列表

获取所有频道的信息

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let page = 987 // Int | 页码 (optional) (default to 1)
let limit = 987 // Int | 每页数量 (optional) (default to 20)
let sourceId = "sourceId_example" // String | 新闻源ID (optional)
let category = "category_example" // String | 频道分类 (optional)
let language = "language_example" // String | 频道语言 (optional)

// 获取频道列表
DefaultAPI.apiV1ChannelsGet(page: page, limit: limit, sourceId: sourceId, category: category, language: language) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **Int** | 页码 | [optional] [default to 1]
 **limit** | **Int** | 每页数量 | [optional] [default to 20]
 **sourceId** | **String** | 新闻源ID | [optional] 
 **category** | **String** | 频道分类 | [optional] 
 **language** | **String** | 频道语言 | [optional] 

### Return type

[**ChannelListResponse**](ChannelListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1ChannelsIdGet**
```swift
    open class func apiV1ChannelsIdGet(id: String, completion: @escaping (_ data: ChannelResponse?, _ error: Error?) -> Void)
```

获取单个频道

根据频道ID获取详细信息

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let id = "id_example" // String | 频道ID

// 获取单个频道
DefaultAPI.apiV1ChannelsIdGet(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | 频道ID | 

### Return type

[**ChannelResponse**](ChannelResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1FeedbackPost**
```swift
    open class func apiV1FeedbackPost(userEventRequest: UserEventRequest, completion: @escaping (_ data: ApiV1FeedbackPost200Response?, _ error: Error?) -> Void)
```

提交用户行为反馈

记录用户的行为事件，用于个性化推荐  支持的事件类型： - view: 查看文章 - click: 点击文章 - like: 点赞文章 - share: 分享文章 - bookmark: 收藏文章 - follow: 关注频道/源 - block: 屏蔽内容 - search: 搜索行为 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let userEventRequest = UserEventRequest(userId: 123, sessionId: "sessionId_example", articleId: 123, eventType: "eventType_example", eventData: 123, ipAddress: "ipAddress_example", userAgent: "userAgent_example", regionCode: "regionCode_example", languageCode: "languageCode_example") // UserEventRequest | 

// 提交用户行为反馈
DefaultAPI.apiV1FeedbackPost(userEventRequest: userEventRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **userEventRequest** | [**UserEventRequest**](UserEventRequest.md) |  | 

### Return type

[**ApiV1FeedbackPost200Response**](ApiV1FeedbackPost200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1LanguagesGet**
```swift
    open class func apiV1LanguagesGet(completion: @escaping (_ data: ApiV1LanguagesGet200Response?, _ error: Error?) -> Void)
```

获取支持的语言列表

获取系统支持的所有语言信息

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK


// 获取支持的语言列表
DefaultAPI.apiV1LanguagesGet() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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
```swift
    open class func apiV1RegionsGet(completion: @escaping (_ data: ApiV1RegionsGet200Response?, _ error: Error?) -> Void)
```

获取支持的地域列表

获取系统支持的所有地域信息

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK


// 获取支持的地域列表
DefaultAPI.apiV1RegionsGet() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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
```swift
    open class func apiV1SourcesGet(page: Int? = nil, limit: Int? = nil, category: String? = nil, language: String? = nil, country: String? = nil, completion: @escaping (_ data: SourceListResponse?, _ error: Error?) -> Void)
```

获取新闻源列表

获取所有新闻源的信息

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let page = 987 // Int | 页码 (optional) (default to 1)
let limit = 987 // Int | 每页数量 (optional) (default to 20)
let category = "category_example" // String | 新闻源分类 (optional)
let language = "language_example" // String | 新闻源语言 (optional)
let country = "country_example" // String | 新闻源国家 (optional)

// 获取新闻源列表
DefaultAPI.apiV1SourcesGet(page: page, limit: limit, category: category, language: language, country: country) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **Int** | 页码 | [optional] [default to 1]
 **limit** | **Int** | 每页数量 | [optional] [default to 20]
 **category** | **String** | 新闻源分类 | [optional] 
 **language** | **String** | 新闻源语言 | [optional] 
 **country** | **String** | 新闻源国家 | [optional] 

### Return type

[**SourceListResponse**](SourceListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1SourcesIdGet**
```swift
    open class func apiV1SourcesIdGet(id: String, completion: @escaping (_ data: SourceResponse?, _ error: Error?) -> Void)
```

获取单个新闻源

根据新闻源ID获取详细信息

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let id = "id_example" // String | 新闻源ID

// 获取单个新闻源
DefaultAPI.apiV1SourcesIdGet(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **String** | 新闻源ID | 

### Return type

[**SourceResponse**](SourceResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1StatsGet**
```swift
    open class func apiV1StatsGet(completion: @escaping (_ data: StatsResponse?, _ error: Error?) -> Void)
```

获取统计信息

获取系统的统计信息，包括文章数量、新闻源数量、频道数量等

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK


// 获取统计信息
DefaultAPI.apiV1StatsGet() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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
```swift
    open class func apiV1UsersIdFeedGet(id: UUID, limit: Int? = nil, offset: Int? = nil, includeTranslations: Bool? = nil, diversity: Diversity_apiV1UsersIdFeedGet? = nil, completion: @escaping (_ data: ApiV1UsersIdFeedGet200Response?, _ error: Error?) -> Void)
```

获取用户个性化文章推荐

根据用户偏好获取个性化的文章推荐列表  支持以下参数： - limit: 每页数量 - offset: 偏移量 - include_translations: 是否包含翻译内容 - diversity: 多样性控制 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let id = 987 // UUID | 用户ID
let limit = 987 // Int | 每页数量 (optional) (default to 20)
let offset = 987 // Int | 偏移量 (optional) (default to 0)
let includeTranslations = true // Bool | 是否包含翻译内容 (optional) (default to true)
let diversity = "diversity_example" // String | 多样性控制 (optional) (default to .medium)

// 获取用户个性化文章推荐
DefaultAPI.apiV1UsersIdFeedGet(id: id, limit: limit, offset: offset, includeTranslations: includeTranslations, diversity: diversity) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **UUID** | 用户ID | 
 **limit** | **Int** | 每页数量 | [optional] [default to 20]
 **offset** | **Int** | 偏移量 | [optional] [default to 0]
 **includeTranslations** | **Bool** | 是否包含翻译内容 | [optional] [default to true]
 **diversity** | **String** | 多样性控制 | [optional] [default to .medium]

### Return type

[**ApiV1UsersIdFeedGet200Response**](ApiV1UsersIdFeedGet200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1UsersIdPreferencesGet**
```swift
    open class func apiV1UsersIdPreferencesGet(id: UUID, completion: @escaping (_ data: UserPreferences?, _ error: Error?) -> Void)
```

获取用户偏好设置

获取指定用户的偏好设置，包括语言、翻译模式、地域等

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let id = 987 // UUID | 用户ID

// 获取用户偏好设置
DefaultAPI.apiV1UsersIdPreferencesGet(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **UUID** | 用户ID | 

### Return type

[**UserPreferences**](UserPreferences.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **apiV1UsersIdPreferencesPut**
```swift
    open class func apiV1UsersIdPreferencesPut(id: UUID, userPreferencesUpdate: UserPreferencesUpdate, completion: @escaping (_ data: UserPreferences?, _ error: Error?) -> Void)
```

更新用户偏好设置

更新指定用户的偏好设置

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK

let id = 987 // UUID | 用户ID
let userPreferencesUpdate = UserPreferencesUpdate(preferredLanguages: ["preferredLanguages_example"], translationMode: "translationMode_example", regionCode: "regionCode_example", timezone: "timezone_example", quietHoursStart: "quietHoursStart_example", quietHoursEnd: "quietHoursEnd_example", pushEnabled: false, pushChannels: ["pushChannels_example"], interests: ["interests_example"], blockedTopics: ["blockedTopics_example"], blockedSources: ["blockedSources_example"]) // UserPreferencesUpdate | 

// 更新用户偏好设置
DefaultAPI.apiV1UsersIdPreferencesPut(id: id, userPreferencesUpdate: userPreferencesUpdate) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **UUID** | 用户ID | 
 **userPreferencesUpdate** | [**UserPreferencesUpdate**](UserPreferencesUpdate.md) |  | 

### Return type

[**UserPreferences**](UserPreferences.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **healthGet**
```swift
    open class func healthGet(completion: @escaping (_ data: HealthGet200Response?, _ error: Error?) -> Void)
```

健康检查

检查API服务的健康状态

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK


// 健康检查
DefaultAPI.healthGet() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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
```swift
    open class func metricsGet(completion: @escaping (_ data: String?, _ error: Error?) -> Void)
```

Prometheus指标

获取Prometheus格式的系统指标数据

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import InfoNewsSDK


// Prometheus指标
DefaultAPI.metricsGet() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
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

