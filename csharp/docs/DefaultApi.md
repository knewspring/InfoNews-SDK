# InfoNews.SDK.Api.DefaultApi

All URIs are relative to *http://localhost:8080*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**ApiV1ArticlesGet**](DefaultApi.md#apiv1articlesget) | **GET** /api/v1/articles | 获取文章列表 |
| [**ApiV1ArticlesIdGet**](DefaultApi.md#apiv1articlesidget) | **GET** /api/v1/articles/{id} | 获取单篇文章 |
| [**ApiV1ArticlesIdTranslatePost**](DefaultApi.md#apiv1articlesidtranslatepost) | **POST** /api/v1/articles/{id}/translate | 翻译文章 |
| [**ApiV1ArticlesIdTranslationsGet**](DefaultApi.md#apiv1articlesidtranslationsget) | **GET** /api/v1/articles/{id}/translations | 获取文章翻译列表 |
| [**ApiV1ArticlesSearchGet**](DefaultApi.md#apiv1articlessearchget) | **GET** /api/v1/articles/search | 搜索文章 |
| [**ApiV1ChannelsGet**](DefaultApi.md#apiv1channelsget) | **GET** /api/v1/channels | 获取频道列表 |
| [**ApiV1ChannelsIdGet**](DefaultApi.md#apiv1channelsidget) | **GET** /api/v1/channels/{id} | 获取单个频道 |
| [**ApiV1FeedbackPost**](DefaultApi.md#apiv1feedbackpost) | **POST** /api/v1/feedback | 提交用户行为反馈 |
| [**ApiV1LanguagesGet**](DefaultApi.md#apiv1languagesget) | **GET** /api/v1/languages | 获取支持的语言列表 |
| [**ApiV1RegionsGet**](DefaultApi.md#apiv1regionsget) | **GET** /api/v1/regions | 获取支持的地域列表 |
| [**ApiV1SourcesGet**](DefaultApi.md#apiv1sourcesget) | **GET** /api/v1/sources | 获取新闻源列表 |
| [**ApiV1SourcesIdGet**](DefaultApi.md#apiv1sourcesidget) | **GET** /api/v1/sources/{id} | 获取单个新闻源 |
| [**ApiV1StatsGet**](DefaultApi.md#apiv1statsget) | **GET** /api/v1/stats | 获取统计信息 |
| [**ApiV1UsersIdFeedGet**](DefaultApi.md#apiv1usersidfeedget) | **GET** /api/v1/users/{id}/feed | 获取用户个性化文章推荐 |
| [**ApiV1UsersIdPreferencesGet**](DefaultApi.md#apiv1usersidpreferencesget) | **GET** /api/v1/users/{id}/preferences | 获取用户偏好设置 |
| [**ApiV1UsersIdPreferencesPut**](DefaultApi.md#apiv1usersidpreferencesput) | **PUT** /api/v1/users/{id}/preferences | 更新用户偏好设置 |
| [**HealthGet**](DefaultApi.md#healthget) | **GET** /health | 健康检查 |
| [**MetricsGet**](DefaultApi.md#metricsget) | **GET** /metrics | Prometheus指标 |

<a id="apiv1articlesget"></a>
# **ApiV1ArticlesGet**
> ArticleListResponse ApiV1ArticlesGet (int? page = null, int? limit = null, string? channelId = null, string? category = null, string? language = null, string? sort = null, string? order = null)

获取文章列表

获取新闻文章列表，支持分页、筛选和排序。  支持以下筛选条件： - channel_id: 按频道筛选 - category: 按分类筛选   - language: 按语言筛选 - page: 页码（默认1） - limit: 每页数量（默认20，最大100） 

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1ArticlesGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var page = 1;  // int? | 页码 (optional)  (default to 1)
            var limit = 20;  // int? | 每页数量 (optional)  (default to 20)
            var channelId = "channelId_example";  // string? | 频道ID (optional) 
            var category = "category_example";  // string? | 文章分类 (optional) 
            var language = "language_example";  // string? | 文章语言 (optional) 
            var sort = "published_at";  // string? | 排序字段 (optional)  (default to published_at)
            var order = "asc";  // string? | 排序方向 (optional)  (default to desc)

            try
            {
                // 获取文章列表
                ArticleListResponse result = apiInstance.ApiV1ArticlesGet(page, limit, channelId, category, language, sort, order);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1ArticlesGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取文章列表
    ApiResponse<ArticleListResponse> response = apiInstance.ApiV1ArticlesGetWithHttpInfo(page, limit, channelId, category, language, sort, order);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **page** | **int?** | 页码 | [optional] [default to 1] |
| **limit** | **int?** | 每页数量 | [optional] [default to 20] |
| **channelId** | **string?** | 频道ID | [optional]  |
| **category** | **string?** | 文章分类 | [optional]  |
| **language** | **string?** | 文章语言 | [optional]  |
| **sort** | **string?** | 排序字段 | [optional] [default to published_at] |
| **order** | **string?** | 排序方向 | [optional] [default to desc] |

### Return type

[**ArticleListResponse**](ArticleListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取文章列表 |  * X-Request-Id - 请求唯一标识符 <br>  * X-RateLimit-Limit - 速率限制总数 <br>  * X-RateLimit-Remaining - 剩余请求数 <br>  * X-RateLimit-Reset - 重置时间戳 <br>  * X-API-Version - API版本 <br>  |
| **400** | 请求参数错误 |  -  |
| **401** | 未授权 |  -  |
| **429** | 请求过于频繁 |  * Retry-After - 重试等待时间（秒） <br>  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1articlesidget"></a>
# **ApiV1ArticlesIdGet**
> ArticleResponse ApiV1ArticlesIdGet (string id)

获取单篇文章

根据文章ID获取单篇文章的详细信息

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1ArticlesIdGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var id = "id_example";  // string | 文章ID

            try
            {
                // 获取单篇文章
                ArticleResponse result = apiInstance.ApiV1ArticlesIdGet(id);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesIdGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1ArticlesIdGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取单篇文章
    ApiResponse<ArticleResponse> response = apiInstance.ApiV1ArticlesIdGetWithHttpInfo(id);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesIdGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | 文章ID |  |

### Return type

[**ArticleResponse**](ArticleResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取文章 |  * X-Request-Id - 请求唯一标识符 <br>  * X-API-Version - API版本 <br>  |
| **401** | 未授权 |  -  |
| **404** | 文章不存在 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1articlesidtranslatepost"></a>
# **ApiV1ArticlesIdTranslatePost**
> ApiV1ArticlesIdTranslatePost202Response ApiV1ArticlesIdTranslatePost (Guid id, ApiV1ArticlesIdTranslatePostRequest apiV1ArticlesIdTranslatePostRequest)

翻译文章

将文章翻译为指定语言  支持以下翻译模式： - title_only: 仅翻译标题 - content_only: 仅翻译内容 - full: 完整翻译（标题+内容+摘要） 

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1ArticlesIdTranslatePostExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var id = "id_example";  // Guid | 文章ID
            var apiV1ArticlesIdTranslatePostRequest = new ApiV1ArticlesIdTranslatePostRequest(); // ApiV1ArticlesIdTranslatePostRequest | 

            try
            {
                // 翻译文章
                ApiV1ArticlesIdTranslatePost202Response result = apiInstance.ApiV1ArticlesIdTranslatePost(id, apiV1ArticlesIdTranslatePostRequest);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesIdTranslatePost: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1ArticlesIdTranslatePostWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 翻译文章
    ApiResponse<ApiV1ArticlesIdTranslatePost202Response> response = apiInstance.ApiV1ArticlesIdTranslatePostWithHttpInfo(id, apiV1ArticlesIdTranslatePostRequest);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesIdTranslatePostWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **Guid** | 文章ID |  |
| **apiV1ArticlesIdTranslatePostRequest** | [**ApiV1ArticlesIdTranslatePostRequest**](ApiV1ArticlesIdTranslatePostRequest.md) |  |  |

### Return type

[**ApiV1ArticlesIdTranslatePost202Response**](ApiV1ArticlesIdTranslatePost202Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | 翻译任务已提交 |  -  |
| **400** | 请求参数错误 |  -  |
| **404** | 文章不存在 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1articlesidtranslationsget"></a>
# **ApiV1ArticlesIdTranslationsGet**
> ApiV1ArticlesIdTranslationsGet200Response ApiV1ArticlesIdTranslationsGet (Guid id)

获取文章翻译列表

获取指定文章的所有可用翻译版本

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1ArticlesIdTranslationsGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var id = "id_example";  // Guid | 文章ID

            try
            {
                // 获取文章翻译列表
                ApiV1ArticlesIdTranslationsGet200Response result = apiInstance.ApiV1ArticlesIdTranslationsGet(id);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesIdTranslationsGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1ArticlesIdTranslationsGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取文章翻译列表
    ApiResponse<ApiV1ArticlesIdTranslationsGet200Response> response = apiInstance.ApiV1ArticlesIdTranslationsGetWithHttpInfo(id);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesIdTranslationsGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **Guid** | 文章ID |  |

### Return type

[**ApiV1ArticlesIdTranslationsGet200Response**](ApiV1ArticlesIdTranslationsGet200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取翻译列表 |  -  |
| **404** | 文章不存在 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1articlessearchget"></a>
# **ApiV1ArticlesSearchGet**
> ArticleSearchResponse ApiV1ArticlesSearchGet (string q, string? channelId = null, string? category = null, string? language = null, DateTime? startDate = null, DateTime? endDate = null, int? page = null, int? limit = null, string? sort = null, string? order = null)

搜索文章

使用全文搜索功能搜索文章。  支持以下搜索参数： - q: 搜索关键词 - channel_id: 按频道筛选 - category: 按分类筛选 - language: 按语言筛选 - start_date: 开始日期（YYYY-MM-DD） - end_date: 结束日期（YYYY-MM-DD） - page: 页码 - limit: 每页数量 

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1ArticlesSearchGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var q = "q_example";  // string | 搜索关键词
            var channelId = "channelId_example";  // string? | 频道ID (optional) 
            var category = "category_example";  // string? | 文章分类 (optional) 
            var language = "language_example";  // string? | 文章语言 (optional) 
            var startDate = DateTime.Parse("2013-10-20");  // DateTime? | 开始日期 (optional) 
            var endDate = DateTime.Parse("2013-10-20");  // DateTime? | 结束日期 (optional) 
            var page = 1;  // int? | 页码 (optional)  (default to 1)
            var limit = 20;  // int? | 每页数量 (optional)  (default to 20)
            var sort = "relevance";  // string? | 排序字段 (optional)  (default to relevance)
            var order = "asc";  // string? | 排序方向 (optional)  (default to desc)

            try
            {
                // 搜索文章
                ArticleSearchResponse result = apiInstance.ApiV1ArticlesSearchGet(q, channelId, category, language, startDate, endDate, page, limit, sort, order);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesSearchGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1ArticlesSearchGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 搜索文章
    ApiResponse<ArticleSearchResponse> response = apiInstance.ApiV1ArticlesSearchGetWithHttpInfo(q, channelId, category, language, startDate, endDate, page, limit, sort, order);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1ArticlesSearchGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **q** | **string** | 搜索关键词 |  |
| **channelId** | **string?** | 频道ID | [optional]  |
| **category** | **string?** | 文章分类 | [optional]  |
| **language** | **string?** | 文章语言 | [optional]  |
| **startDate** | **DateTime?** | 开始日期 | [optional]  |
| **endDate** | **DateTime?** | 结束日期 | [optional]  |
| **page** | **int?** | 页码 | [optional] [default to 1] |
| **limit** | **int?** | 每页数量 | [optional] [default to 20] |
| **sort** | **string?** | 排序字段 | [optional] [default to relevance] |
| **order** | **string?** | 排序方向 | [optional] [default to desc] |

### Return type

[**ArticleSearchResponse**](ArticleSearchResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功搜索文章 |  * X-Request-Id - 请求唯一标识符 <br>  * X-API-Version - API版本 <br>  |
| **400** | 请求参数错误 |  -  |
| **401** | 未授权 |  -  |
| **429** | 请求过于频繁 |  * Retry-After - 重试等待时间（秒） <br>  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1channelsget"></a>
# **ApiV1ChannelsGet**
> ChannelListResponse ApiV1ChannelsGet (int? page = null, int? limit = null, string? sourceId = null, string? category = null, string? language = null)

获取频道列表

获取所有频道的信息

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1ChannelsGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var page = 1;  // int? | 页码 (optional)  (default to 1)
            var limit = 20;  // int? | 每页数量 (optional)  (default to 20)
            var sourceId = "sourceId_example";  // string? | 新闻源ID (optional) 
            var category = "category_example";  // string? | 频道分类 (optional) 
            var language = "language_example";  // string? | 频道语言 (optional) 

            try
            {
                // 获取频道列表
                ChannelListResponse result = apiInstance.ApiV1ChannelsGet(page, limit, sourceId, category, language);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1ChannelsGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1ChannelsGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取频道列表
    ApiResponse<ChannelListResponse> response = apiInstance.ApiV1ChannelsGetWithHttpInfo(page, limit, sourceId, category, language);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1ChannelsGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **page** | **int?** | 页码 | [optional] [default to 1] |
| **limit** | **int?** | 每页数量 | [optional] [default to 20] |
| **sourceId** | **string?** | 新闻源ID | [optional]  |
| **category** | **string?** | 频道分类 | [optional]  |
| **language** | **string?** | 频道语言 | [optional]  |

### Return type

[**ChannelListResponse**](ChannelListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取频道列表 |  * X-Request-Id - 请求唯一标识符 <br>  * X-API-Version - API版本 <br>  |
| **401** | 未授权 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1channelsidget"></a>
# **ApiV1ChannelsIdGet**
> ChannelResponse ApiV1ChannelsIdGet (string id)

获取单个频道

根据频道ID获取详细信息

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1ChannelsIdGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var id = "id_example";  // string | 频道ID

            try
            {
                // 获取单个频道
                ChannelResponse result = apiInstance.ApiV1ChannelsIdGet(id);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1ChannelsIdGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1ChannelsIdGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取单个频道
    ApiResponse<ChannelResponse> response = apiInstance.ApiV1ChannelsIdGetWithHttpInfo(id);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1ChannelsIdGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | 频道ID |  |

### Return type

[**ChannelResponse**](ChannelResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取频道 |  * X-Request-Id - 请求唯一标识符 <br>  * X-API-Version - API版本 <br>  |
| **401** | 未授权 |  -  |
| **404** | 频道不存在 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1feedbackpost"></a>
# **ApiV1FeedbackPost**
> ApiV1FeedbackPost200Response ApiV1FeedbackPost (UserEventRequest userEventRequest)

提交用户行为反馈

记录用户的行为事件，用于个性化推荐  支持的事件类型： - view: 查看文章 - click: 点击文章 - like: 点赞文章 - share: 分享文章 - bookmark: 收藏文章 - follow: 关注频道/源 - block: 屏蔽内容 - search: 搜索行为 

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1FeedbackPostExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var userEventRequest = new UserEventRequest(); // UserEventRequest | 

            try
            {
                // 提交用户行为反馈
                ApiV1FeedbackPost200Response result = apiInstance.ApiV1FeedbackPost(userEventRequest);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1FeedbackPost: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1FeedbackPostWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 提交用户行为反馈
    ApiResponse<ApiV1FeedbackPost200Response> response = apiInstance.ApiV1FeedbackPostWithHttpInfo(userEventRequest);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1FeedbackPostWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **userEventRequest** | [**UserEventRequest**](UserEventRequest.md) |  |  |

### Return type

[**ApiV1FeedbackPost200Response**](ApiV1FeedbackPost200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功记录反馈 |  -  |
| **400** | 请求参数错误 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1languagesget"></a>
# **ApiV1LanguagesGet**
> ApiV1LanguagesGet200Response ApiV1LanguagesGet ()

获取支持的语言列表

获取系统支持的所有语言信息

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1LanguagesGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);

            try
            {
                // 获取支持的语言列表
                ApiV1LanguagesGet200Response result = apiInstance.ApiV1LanguagesGet();
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1LanguagesGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1LanguagesGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取支持的语言列表
    ApiResponse<ApiV1LanguagesGet200Response> response = apiInstance.ApiV1LanguagesGetWithHttpInfo();
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1LanguagesGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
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


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取语言列表 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1regionsget"></a>
# **ApiV1RegionsGet**
> ApiV1RegionsGet200Response ApiV1RegionsGet ()

获取支持的地域列表

获取系统支持的所有地域信息

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1RegionsGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);

            try
            {
                // 获取支持的地域列表
                ApiV1RegionsGet200Response result = apiInstance.ApiV1RegionsGet();
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1RegionsGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1RegionsGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取支持的地域列表
    ApiResponse<ApiV1RegionsGet200Response> response = apiInstance.ApiV1RegionsGetWithHttpInfo();
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1RegionsGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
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


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取地域列表 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1sourcesget"></a>
# **ApiV1SourcesGet**
> SourceListResponse ApiV1SourcesGet (int? page = null, int? limit = null, string? category = null, string? language = null, string? country = null)

获取新闻源列表

获取所有新闻源的信息

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1SourcesGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var page = 1;  // int? | 页码 (optional)  (default to 1)
            var limit = 20;  // int? | 每页数量 (optional)  (default to 20)
            var category = "category_example";  // string? | 新闻源分类 (optional) 
            var language = "language_example";  // string? | 新闻源语言 (optional) 
            var country = "country_example";  // string? | 新闻源国家 (optional) 

            try
            {
                // 获取新闻源列表
                SourceListResponse result = apiInstance.ApiV1SourcesGet(page, limit, category, language, country);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1SourcesGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1SourcesGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取新闻源列表
    ApiResponse<SourceListResponse> response = apiInstance.ApiV1SourcesGetWithHttpInfo(page, limit, category, language, country);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1SourcesGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **page** | **int?** | 页码 | [optional] [default to 1] |
| **limit** | **int?** | 每页数量 | [optional] [default to 20] |
| **category** | **string?** | 新闻源分类 | [optional]  |
| **language** | **string?** | 新闻源语言 | [optional]  |
| **country** | **string?** | 新闻源国家 | [optional]  |

### Return type

[**SourceListResponse**](SourceListResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取新闻源列表 |  * X-Request-Id - 请求唯一标识符 <br>  * X-API-Version - API版本 <br>  |
| **401** | 未授权 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1sourcesidget"></a>
# **ApiV1SourcesIdGet**
> SourceResponse ApiV1SourcesIdGet (string id)

获取单个新闻源

根据新闻源ID获取详细信息

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1SourcesIdGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var id = "id_example";  // string | 新闻源ID

            try
            {
                // 获取单个新闻源
                SourceResponse result = apiInstance.ApiV1SourcesIdGet(id);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1SourcesIdGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1SourcesIdGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取单个新闻源
    ApiResponse<SourceResponse> response = apiInstance.ApiV1SourcesIdGetWithHttpInfo(id);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1SourcesIdGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | 新闻源ID |  |

### Return type

[**SourceResponse**](SourceResponse.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取新闻源 |  * X-Request-Id - 请求唯一标识符 <br>  * X-API-Version - API版本 <br>  |
| **401** | 未授权 |  -  |
| **404** | 新闻源不存在 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1statsget"></a>
# **ApiV1StatsGet**
> StatsResponse ApiV1StatsGet ()

获取统计信息

获取系统的统计信息，包括文章数量、新闻源数量、频道数量等

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1StatsGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);

            try
            {
                // 获取统计信息
                StatsResponse result = apiInstance.ApiV1StatsGet();
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1StatsGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1StatsGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取统计信息
    ApiResponse<StatsResponse> response = apiInstance.ApiV1StatsGetWithHttpInfo();
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1StatsGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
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


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取统计信息 |  * X-Request-Id - 请求唯一标识符 <br>  * X-API-Version - API版本 <br>  |
| **401** | 未授权 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1usersidfeedget"></a>
# **ApiV1UsersIdFeedGet**
> ApiV1UsersIdFeedGet200Response ApiV1UsersIdFeedGet (Guid id, int? limit = null, int? offset = null, bool? includeTranslations = null, string? diversity = null)

获取用户个性化文章推荐

根据用户偏好获取个性化的文章推荐列表  支持以下参数： - limit: 每页数量 - offset: 偏移量 - include_translations: 是否包含翻译内容 - diversity: 多样性控制 

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1UsersIdFeedGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var id = "id_example";  // Guid | 用户ID
            var limit = 20;  // int? | 每页数量 (optional)  (default to 20)
            var offset = 0;  // int? | 偏移量 (optional)  (default to 0)
            var includeTranslations = true;  // bool? | 是否包含翻译内容 (optional)  (default to true)
            var diversity = "low";  // string? | 多样性控制 (optional)  (default to medium)

            try
            {
                // 获取用户个性化文章推荐
                ApiV1UsersIdFeedGet200Response result = apiInstance.ApiV1UsersIdFeedGet(id, limit, offset, includeTranslations, diversity);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1UsersIdFeedGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1UsersIdFeedGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取用户个性化文章推荐
    ApiResponse<ApiV1UsersIdFeedGet200Response> response = apiInstance.ApiV1UsersIdFeedGetWithHttpInfo(id, limit, offset, includeTranslations, diversity);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1UsersIdFeedGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **Guid** | 用户ID |  |
| **limit** | **int?** | 每页数量 | [optional] [default to 20] |
| **offset** | **int?** | 偏移量 | [optional] [default to 0] |
| **includeTranslations** | **bool?** | 是否包含翻译内容 | [optional] [default to true] |
| **diversity** | **string?** | 多样性控制 | [optional] [default to medium] |

### Return type

[**ApiV1UsersIdFeedGet200Response**](ApiV1UsersIdFeedGet200Response.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取个性化推荐 |  -  |
| **404** | 用户不存在 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1usersidpreferencesget"></a>
# **ApiV1UsersIdPreferencesGet**
> UserPreferences ApiV1UsersIdPreferencesGet (Guid id)

获取用户偏好设置

获取指定用户的偏好设置，包括语言、翻译模式、地域等

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1UsersIdPreferencesGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var id = "id_example";  // Guid | 用户ID

            try
            {
                // 获取用户偏好设置
                UserPreferences result = apiInstance.ApiV1UsersIdPreferencesGet(id);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1UsersIdPreferencesGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1UsersIdPreferencesGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 获取用户偏好设置
    ApiResponse<UserPreferences> response = apiInstance.ApiV1UsersIdPreferencesGetWithHttpInfo(id);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1UsersIdPreferencesGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **Guid** | 用户ID |  |

### Return type

[**UserPreferences**](UserPreferences.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取用户偏好 |  -  |
| **404** | 用户不存在 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="apiv1usersidpreferencesput"></a>
# **ApiV1UsersIdPreferencesPut**
> UserPreferences ApiV1UsersIdPreferencesPut (Guid id, UserPreferencesUpdate userPreferencesUpdate)

更新用户偏好设置

更新指定用户的偏好设置

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class ApiV1UsersIdPreferencesPutExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            // Configure API key authorization: ApiKeyAuth
            config.AddApiKey("X-API-Key", "YOUR_API_KEY");
            // Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
            // config.AddApiKeyPrefix("X-API-Key", "Bearer");

            var apiInstance = new DefaultApi(config);
            var id = "id_example";  // Guid | 用户ID
            var userPreferencesUpdate = new UserPreferencesUpdate(); // UserPreferencesUpdate | 

            try
            {
                // 更新用户偏好设置
                UserPreferences result = apiInstance.ApiV1UsersIdPreferencesPut(id, userPreferencesUpdate);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.ApiV1UsersIdPreferencesPut: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ApiV1UsersIdPreferencesPutWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 更新用户偏好设置
    ApiResponse<UserPreferences> response = apiInstance.ApiV1UsersIdPreferencesPutWithHttpInfo(id, userPreferencesUpdate);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.ApiV1UsersIdPreferencesPutWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **Guid** | 用户ID |  |
| **userPreferencesUpdate** | [**UserPreferencesUpdate**](UserPreferencesUpdate.md) |  |  |

### Return type

[**UserPreferences**](UserPreferences.md)

### Authorization

[ApiKeyAuth](../README.md#ApiKeyAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功更新用户偏好 |  -  |
| **400** | 请求参数错误 |  -  |
| **404** | 用户不存在 |  -  |
| **500** | 服务器内部错误 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="healthget"></a>
# **HealthGet**
> HealthGet200Response HealthGet ()

健康检查

检查API服务的健康状态

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class HealthGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            var apiInstance = new DefaultApi(config);

            try
            {
                // 健康检查
                HealthGet200Response result = apiInstance.HealthGet();
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.HealthGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the HealthGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // 健康检查
    ApiResponse<HealthGet200Response> response = apiInstance.HealthGetWithHttpInfo();
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.HealthGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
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


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 服务正常 |  * X-Request-Id - 请求唯一标识符 <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="metricsget"></a>
# **MetricsGet**
> string MetricsGet ()

Prometheus指标

获取Prometheus格式的系统指标数据

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using InfoNews.SDK.Api;
using InfoNews.SDK.Client;
using InfoNews.SDK.Model;

namespace Example
{
    public class MetricsGetExample
    {
        public static void Main()
        {
            Configuration config = new Configuration();
            config.BasePath = "http://localhost:8080";
            var apiInstance = new DefaultApi(config);

            try
            {
                // Prometheus指标
                string result = apiInstance.MetricsGet();
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DefaultApi.MetricsGet: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the MetricsGetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Prometheus指标
    ApiResponse<string> response = apiInstance.MetricsGetWithHttpInfo();
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DefaultApi.MetricsGetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters
This endpoint does not need any parameter.
### Return type

**string**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | 成功获取指标数据 |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

