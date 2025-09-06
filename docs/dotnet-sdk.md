---
sidebar_position: 6
---

# .NET SDK

基于 .NET 6+ 的 InfoNews API 客户端 SDK，支持 Windows、macOS 和 Linux 平台。

## 安装

### NuGet

```bash
dotnet add package InfoNews.SDK
```

### Package Manager

```powershell
Install-Package InfoNews.SDK
```

## 基本用法

### 初始化客户端

```csharp
using InfoNews.SDK.Client;
using InfoNews.SDK.Client.Configuration;

// 配置 API 客户端
var configuration = new Configuration
{
    BasePath = "https://api.infonews.com",
    ApiKey = new Dictionary<string, string>
    {
        ["X-API-Key"] = "your-api-key-here"
    }
};

// 创建 API 实例
var newsApi = new DefaultApi(configuration);
```

### 获取新闻文章

```csharp
async Task<List<Article>> FetchNewsAsync(string? category = null)
{
    try
    {
        var response = await newsApi.ApiV1ArticlesGetAsync(
            page: 1,
            limit: 20,
            category: category
        );
        
        if (response.Data?.Success == true)
        {
            var articles = response.Data.Data ?? new List<Article>();
            
            foreach (var article in articles)
            {
                Console.WriteLine($"标题: {article.Title}");
                Console.WriteLine($"分类: {article.Category}");
            }
            
            return articles;
        }
        
        return new List<Article>();
    }
    catch (Exception ex)
    {
        Console.WriteLine($"获取文章失败: {ex.Message}");
        return new List<Article>();
    }
}
```

### 搜索文章

```csharp
async Task<List<Article>> SearchNewsAsync(string query)
{
    try
    {
        var response = await newsApi.ApiV1ArticlesSearchGetAsync(
            query: query,
            language: "zh-CN",
            page: 1,
            limit: 10
        );
        
        return response.Data?.Data ?? new List<Article>();
    }
    catch (Exception ex)
    {
        Console.WriteLine($"搜索失败: {ex.Message}");
        return new List<Article>();
    }
}
```

## ASP.NET Core 集成

### 依赖注入配置

```csharp
// Program.cs
using InfoNews.SDK.Client;

var builder = WebApplication.CreateBuilder(args);

// 配置 InfoNews SDK
builder.Services.AddSingleton<IConfiguration>(provider =>
{
    var config = builder.Configuration;
    return new Configuration
    {
        BasePath = config["InfoNews:BaseUrl"],
        ApiKey = new Dictionary<string, string>
        {
            ["X-API-Key"] = config["InfoNews:ApiKey"]
        }
    };
});

builder.Services.AddScoped<DefaultApi>();

var app = builder.Build();
```

### 控制器使用

```csharp
[ApiController]
[Route("api/[controller]")]
public class NewsController : ControllerBase
{
    private readonly DefaultApi _newsApi;
    private readonly ILogger<NewsController> _logger;
    
    public NewsController(DefaultApi newsApi, ILogger<NewsController> logger)
    {
        _newsApi = newsApi;
        _logger = logger;
    }
    
    [HttpGet]
    public async Task<IActionResult> GetNews(
        [FromQuery] string? category,
        [FromQuery] int page = 1,
        [FromQuery] int limit = 20)
    {
        try
        {
            var response = await _newsApi.ApiV1ArticlesGetAsync(
                category: category,
                page: page,
                limit: limit
            );
            
            return Ok(response.Data);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "获取新闻失败");
            return StatusCode(500, new { error = "服务器内部错误" });
        }
    }
    
    [HttpGet("search")]
    public async Task<IActionResult> SearchNews(
        [FromQuery] string query,
        [FromQuery] string language = "zh-CN")
    {
        try
        {
            var response = await _newsApi.ApiV1ArticlesSearchGetAsync(
                query: query,
                language: language,
                page: 1,
                limit: 20
            );
            
            return Ok(response.Data);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "搜索新闻失败");
            return StatusCode(500, new { error = "服务器内部错误" });
        }
    }
}
```

### 中间件

```csharp
public class NewsProxyMiddleware
{
    private readonly RequestDelegate _next;
    private readonly DefaultApi _newsApi;
    private readonly ILogger<NewsProxyMiddleware> _logger;
    
    public NewsProxyMiddleware(
        RequestDelegate next,
        DefaultApi newsApi,
        ILogger<NewsProxyMiddleware> logger)
    {
        _next = next;
        _newsApi = newsApi;
        _logger = logger;
    }
    
    public async Task InvokeAsync(HttpContext context)
    {
        if (context.Request.Path.StartsWithSegments("/api/news"))
        {
            await HandleNewsRequest(context);
            return;
        }
        
        await _next(context);
    }
    
    private async Task HandleNewsRequest(HttpContext context)
    {
        try
        {
            var query = context.Request.Query;
            var category = query["category"].ToString();
            var page = int.TryParse(query["page"], out var p) ? p : 1;
            var limit = int.TryParse(query["limit"], out var l) ? l : 20;
            
            var response = await _newsApi.ApiV1ArticlesGetAsync(
                category: category,
                page: page,
                limit: limit
            );
            
            context.Response.StatusCode = 200;
            context.Response.ContentType = "application/json";
            
            var json = JsonSerializer.Serialize(response.Data);
            await context.Response.WriteAsync(json);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "处理新闻请求失败");
            context.Response.StatusCode = 500;
            await context.Response.WriteAsync("{\"error\":\"服务器内部错误\"}");
        }
    }
}

// 在 Program.cs 中注册
app.UseMiddleware<NewsProxyMiddleware>();
```

## 缓存策略

### 内存缓存

```csharp
public class NewsCacheService
{
    private readonly IMemoryCache _cache;
    private readonly DefaultApi _newsApi;
    private readonly ILogger<NewsCacheService> _logger;
    
    public NewsCacheService(
        IMemoryCache cache,
        DefaultApi newsApi,
        ILogger<NewsCacheService> logger)
    {
        _cache = cache;
        _newsApi = newsApi;
        _logger = logger;
    }
    
    public async Task<List<Article>> GetNewsAsync(
        string? category = null,
        int page = 1,
        int limit = 20)
    {
        var cacheKey = $"news_{category}_{page}_{limit}";
        
        if (_cache.TryGetValue(cacheKey, out List<Article>? cachedArticles))
        {
            _logger.LogInformation("从缓存获取新闻数据");
            return cachedArticles!;
        }
        
        try
        {
            var response = await _newsApi.ApiV1ArticlesGetAsync(
                category: category,
                page: page,
                limit: limit
            );
            
            var articles = response.Data?.Data ?? new List<Article>();
            
            // 缓存 5 分钟
            var cacheOptions = new MemoryCacheEntryOptions()
                .SetAbsoluteExpiration(TimeSpan.FromMinutes(5));
            
            _cache.Set(cacheKey, articles, cacheOptions);
            
            return articles;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "获取新闻数据失败");
            throw;
        }
    }
    
    public void ClearCache()
    {
        _cache.Clear();
        _logger.LogInformation("新闻缓存已清空");
    }
}
```

### Redis 缓存

```csharp
public class NewsRedisCacheService
{
    private readonly IDistributedCache _cache;
    private readonly DefaultApi _newsApi;
    private readonly ILogger<NewsRedisCacheService> _logger;
    
    public NewsRedisCacheService(
        IDistributedCache cache,
        DefaultApi newsApi,
        ILogger<NewsRedisCacheService> logger)
    {
        _cache = cache;
        _newsApi = newsApi;
        _logger = logger;
    }
    
    public async Task<List<Article>> GetNewsAsync(
        string? category = null,
        int page = 1,
        int limit = 20)
    {
        var cacheKey = $"news:{category}:{page}:{limit}";
        
        var cachedJson = await _cache.GetStringAsync(cacheKey);
        if (!string.IsNullOrEmpty(cachedJson))
        {
            try
            {
                var articles = JsonSerializer.Deserialize<List<Article>>(cachedJson);
                _logger.LogInformation("从 Redis 缓存获取新闻数据");
                return articles ?? new List<Article>();
            }
            catch (Exception ex)
            {
                _logger.LogWarning(ex, "反序列化缓存数据失败");
            }
        }
        
        try
        {
            var response = await _newsApi.ApiV1ArticlesGetAsync(
                category: category,
                page: page,
                limit: limit
            );
            
            var articles = response.Data?.Data ?? new List<Article>();
            
            // 缓存到 Redis，过期时间 10 分钟
            var cacheOptions = new DistributedCacheEntryOptions
            {
                AbsoluteExpirationRelativeToNow = TimeSpan.FromMinutes(10)
            };
            
            var json = JsonSerializer.Serialize(articles);
            await _cache.SetStringAsync(cacheKey, json, cacheOptions);
            
            return articles;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "获取新闻数据失败");
            throw;
        }
    }
}
```

## 错误处理

### 自定义异常

```csharp
public class NewsApiException : Exception
{
    public int StatusCode { get; }
    public string ErrorCode { get; }
    
    public NewsApiException(string message, int statusCode, string errorCode)
        : base(message)
    {
        StatusCode = statusCode;
        ErrorCode = errorCode;
    }
}

public class NewsApiErrorHandler
{
    public static async Task<T> SafeApiCallAsync<T>(Func<Task<T>> apiCall)
    {
        try
        {
            return await apiCall();
        }
        catch (ApiException ex)
        {
            var statusCode = ex.ErrorCode;
            var message = ex.Message;
            
            switch (statusCode)
            {
                case 401:
                    throw new NewsApiException("认证失败，请检查 API Key", 401, "UNAUTHORIZED");
                case 404:
                    throw new NewsApiException("资源未找到", 404, "NOT_FOUND");
                case 429:
                    throw new NewsApiException("请求过于频繁，请稍后重试", 429, "RATE_LIMITED");
                case 500:
                    throw new NewsApiException("服务器内部错误", 500, "INTERNAL_ERROR");
                default:
                    throw new NewsApiException($"API 错误: {message}", statusCode, "API_ERROR");
            }
        }
        catch (HttpRequestException ex)
        {
            throw new NewsApiException($"网络错误: {ex.Message}", 0, "NETWORK_ERROR");
        }
        catch (Exception ex)
        {
            throw new NewsApiException($"未知错误: {ex.Message}", 0, "UNKNOWN_ERROR");
        }
    }
}

// 使用示例
public async Task<List<Article>> GetNewsWithErrorHandlingAsync(string? category)
{
    return await NewsApiErrorHandler.SafeApiCallAsync(async () =>
    {
        var response = await _newsApi.ApiV1ArticlesGetAsync(category: category);
        return response.Data?.Data ?? new List<Article>();
    });
}
```

### 全局异常处理

```csharp
public class GlobalExceptionHandler : IExceptionHandler
{
    private readonly ILogger<GlobalExceptionHandler> _logger;
    
    public GlobalExceptionHandler(ILogger<GlobalExceptionHandler> logger)
    {
        _logger = logger;
    }
    
    public async ValueTask<bool> TryHandleAsync(
        HttpContext httpContext,
        Exception exception,
        CancellationToken cancellationToken)
    {
        if (exception is NewsApiException newsEx)
        {
            _logger.LogWarning("InfoNews API 错误: {StatusCode} - {Message}", 
                newsEx.StatusCode, newsEx.Message);
            
            httpContext.Response.StatusCode = newsEx.StatusCode;
            httpContext.Response.ContentType = "application/json";
            
            var errorResponse = new
            {
                error = newsEx.Message,
                code = newsEx.ErrorCode,
                statusCode = newsEx.StatusCode
            };
            
            var json = JsonSerializer.Serialize(errorResponse);
            await httpContext.Response.WriteAsync(json, cancellationToken);
            
            return true;
        }
        
        return false;
    }
}

// 在 Program.cs 中注册
builder.Services.AddExceptionHandler<GlobalExceptionHandler>();
```

## 性能优化

### HTTP 客户端工厂

```csharp
// Program.cs
builder.Services.AddHttpClient<DefaultApi>((serviceProvider, client) =>
{
    var config = serviceProvider.GetRequiredService<IConfiguration>();
    client.BaseAddress = new Uri(config["InfoNews:BaseUrl"]);
    client.DefaultRequestHeaders.Add("X-API-Key", config["InfoNews:ApiKey"]);
    
    // 配置超时
    client.Timeout = TimeSpan.FromSeconds(30);
})
.ConfigurePrimaryHttpMessageHandler(() => new SocketsHttpHandler
{
    PooledConnectionLifetime = TimeSpan.FromMinutes(2),
    MaxConnectionsPerServer = 100,
    EnableMultipleHttp2Connections = true
})
.AddPolicyHandler(GetRetryPolicy())
.AddPolicyHandler(GetCircuitBreakerPolicy());
```

### 重试策略

```csharp
private static IAsyncPolicy<HttpResponseMessage> GetRetryPolicy()
{
    return HttpPolicyExtensions
        .HandleTransientHttpError()
        .OrResult(msg => msg.StatusCode == HttpStatusCode.TooManyRequests)
        .WaitAndRetryAsync(3, retryAttempt => 
            TimeSpan.FromSeconds(Math.Pow(2, retryAttempt)));
}

private static IAsyncPolicy<HttpResponseMessage> GetCircuitBreakerPolicy()
{
    return HttpPolicyExtensions
        .HandleTransientHttpError()
        .CircuitBreakerAsync(5, TimeSpan.FromSeconds(30));
}
```

### 响应压缩

```csharp
// Program.cs
builder.Services.AddResponseCompression(options =>
{
    options.EnableForHttps = true;
    options.Providers.Add<BrotliCompressionProvider>();
    options.Providers.Add<GzipCompressionProvider>();
});

// 在中间件管道中使用
app.UseResponseCompression();
```

## 实时更新

### SignalR 集成

```csharp
public class NewsHub : Hub
{
    private readonly DefaultApi _newsApi;
    private readonly ILogger<NewsHub> _logger;
    
    public NewsHub(DefaultApi newsApi, ILogger<NewsHub> logger)
    {
        _newsApi = newsApi;
        _logger = logger;
    }
    
    public async Task JoinNewsGroup(string category)
    {
        await Groups.AddToGroupAsync(Context.ConnectionId, $"news_{category}");
        _logger.LogInformation("用户 {ConnectionId} 加入新闻组 {Category}", 
            Context.ConnectionId, category);
    }
    
    public async Task LeaveNewsGroup(string category)
    {
        await Groups.RemoveFromGroupAsync(Context.ConnectionId, $"news_{category}");
        _logger.LogInformation("用户 {ConnectionId} 离开新闻组 {Category}", 
            Context.ConnectionId, category);
    }
    
    public async Task SendNewsUpdate(string category, Article article)
    {
        await Clients.Group($"news_{category}").SendAsync("ReceiveNewsUpdate", article);
        _logger.LogInformation("向组 {Category} 发送新闻更新", category);
    }
}

// 在 Program.cs 中注册
builder.Services.AddSignalR();
app.MapHub<NewsHub>("/newsHub");
```

### 后台服务

```csharp
public class NewsBackgroundService : BackgroundService
{
    private readonly IServiceProvider _serviceProvider;
    private readonly ILogger<NewsBackgroundService> _logger;
    private readonly IHubContext<NewsHub> _hubContext;
    
    public NewsBackgroundService(
        IServiceProvider serviceProvider,
        ILogger<NewsBackgroundService> logger,
        IHubContext<NewsHub> hubContext)
    {
        _serviceProvider = serviceProvider;
        _logger = logger;
        _hubContext = hubContext;
    }
    
    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        while (!stoppingToken.IsCancellationRequested)
        {
            try
            {
                await CheckForNewsUpdatesAsync(stoppingToken);
                await Task.Delay(TimeSpan.FromMinutes(5), stoppingToken);
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "检查新闻更新失败");
                await Task.Delay(TimeSpan.FromMinutes(1), stoppingToken);
            }
        }
    }
    
    private async Task CheckForNewsUpdatesAsync(CancellationToken cancellationToken)
    {
        using var scope = _serviceProvider.CreateScope();
        var newsApi = scope.ServiceProvider.GetRequiredService<DefaultApi>();
        
        var categories = new[] { "technology", "business", "politics" };
        
        foreach (var category in categories)
        {
            try
            {
                var response = await newsApi.ApiV1ArticlesGetAsync(
                    category: category,
                    page: 1,
                    limit: 5,
                    cancellationToken: cancellationToken
                );
                
                var articles = response.Data?.Data ?? new List<Article>();
                
                if (articles.Any())
                {
                    var latestArticle = articles.First();
                    await _hubContext.Clients.Group($"news_{category}")
                        .SendAsync("ReceiveNewsUpdate", latestArticle, cancellationToken);
                }
            }
            catch (Exception ex)
            {
                _logger.LogWarning(ex, "获取分类 {Category} 的新闻失败", category);
            }
        }
    }
}

// 在 Program.cs 中注册
builder.Services.AddHostedService<NewsBackgroundService>();
```

## 安全特性

### 证书绑定

```csharp
public class CertificatePinningHandler : DelegatingHandler
{
    private readonly Dictionary<string, string> _expectedFingerprints;
    
    public CertificatePinningHandler()
    {
        _expectedFingerprints = new Dictionary<string, string>
        {
            ["api.infonews.com"] = "AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA"
        };
    }
    
    protected override async Task<HttpResponseMessage> SendAsync(
        HttpRequestMessage request, 
        CancellationToken cancellationToken)
    {
        var response = await base.SendAsync(request, cancellationToken);
        
        if (request.RequestUri?.Host != null && 
            _expectedFingerprints.TryGetValue(request.RequestUri.Host, out var expectedFingerprint))
        {
            var actualFingerprint = GetCertificateFingerprint(response);
            
            if (actualFingerprint != expectedFingerprint)
            {
                throw new SecurityException("证书指纹不匹配");
            }
        }
        
        return response;
    }
    
    private string GetCertificateFingerprint(HttpResponseMessage response)
    {
        // 实现证书指纹获取逻辑
        return "";
    }
}
```

### 请求签名

```csharp
using System.Security.Cryptography;
using System.Text;

public class SecureNewsApi
{
    private readonly string _apiKey;
    private readonly string _secretKey;
    private readonly DefaultApi _newsApi;
    
    public SecureNewsApi(string apiKey, string secretKey, DefaultApi newsApi)
    {
        _apiKey = apiKey;
        _secretKey = secretKey;
        _newsApi = newsApi;
    }
    
    private string GenerateSignature(string endpoint, long timestamp)
    {
        var data = $"{endpoint}:{timestamp}";
        var key = Encoding.UTF8.GetBytes(_secretKey);
        var message = Encoding.UTF8.GetBytes(data);
        
        using var hmac = new HMACSHA256(key);
        var hash = hmac.ComputeHash(message);
        return Convert.ToBase64String(hash);
    }
    
    private Dictionary<string, string> GetSecurityHeaders(string endpoint)
    {
        var timestamp = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds();
        var signature = GenerateSignature(endpoint, timestamp);
        
        return new Dictionary<string, string>
        {
            ["X-API-Key"] = _apiKey,
            ["X-Timestamp"] = timestamp.ToString(),
            ["X-Signature"] = signature
        };
    }
    
    public async Task<List<Article>> GetArticlesAsync(string? category = null)
    {
        var headers = GetSecurityHeaders("/api/v1/articles");
        
        // 应用安全头到请求
        foreach (var header in headers)
        {
            // 这里需要修改 SDK 以支持动态头
        }
        
        var response = await _newsApi.ApiV1ArticlesGetAsync(category: category);
        return response.Data?.Data ?? new List<Article>();
    }
}
```

## 测试

### 单元测试

```csharp
using Xunit;
using Moq;
using InfoNews.SDK.Client;

public class NewsServiceTests
{
    private readonly Mock<DefaultApi> _mockNewsApi;
    private readonly NewsService _newsService;
    
    public NewsServiceTests()
    {
        _mockNewsApi = new Mock<DefaultApi>();
        _newsService = new NewsService(_mockNewsApi.Object);
    }
    
    [Fact]
    public async Task GetNewsAsync_ShouldReturnArticles_WhenApiCallSucceeds()
    {
        // Arrange
        var expectedArticles = new List<Article>
        {
            new Article { Id = "1", Title = "测试文章", Category = "tech" }
        };
        
        var mockResponse = new ApiResponse<ArticleListResponse>
        {
            Data = new ArticleListResponse
            {
                Success = true,
                Data = expectedArticles,
                Meta = new PageMeta { Page = 1, Limit = 20, Total = 1 }
            }
        };
        
        _mockNewsApi.Setup(x => x.ApiV1ArticlesGetAsync(
            It.IsAny<string>(), It.IsAny<int>(), It.IsAny<int>(), default))
            .ReturnsAsync(mockResponse);
        
        // Act
        var result = await _newsService.GetNewsAsync();
        
        // Assert
        Assert.NotNull(result);
        Assert.Single(result);
        Assert.Equal("测试文章", result.First().Title);
        
        _mockNewsApi.Verify(x => x.ApiV1ArticlesGetAsync(
            It.IsAny<string>(), It.IsAny<int>(), It.IsAny<int>(), default), 
            Times.Once);
    }
    
    [Fact]
    public async Task GetNewsAsync_ShouldReturnEmptyList_WhenApiCallFails()
    {
        // Arrange
        _mockNewsApi.Setup(x => x.ApiV1ArticlesGetAsync(
            It.IsAny<string>(), It.IsAny<int>(), It.IsAny<int>(), default))
            .ThrowsAsync(new Exception("API 调用失败"));
        
        // Act
        var result = await _newsService.GetNewsAsync();
        
        // Assert
        Assert.NotNull(result);
        Assert.Empty(result);
    }
}
```

### 集成测试

```csharp
public class NewsControllerIntegrationTests : IClassFixture<WebApplicationFactory<Program>>
{
    private readonly WebApplicationFactory<Program> _factory;
    
    public NewsControllerIntegrationTests(WebApplicationFactory<Program> factory)
    {
        _factory = factory;
    }
    
    [Fact]
    public async Task GetNews_ShouldReturnOkResult()
    {
        // Arrange
        var client = _factory.CreateClient();
        
        // Act
        var response = await client.GetAsync("/api/news");
        
        // Assert
        response.EnsureSuccessStatusCode();
        Assert.Equal("application/json", response.Content.Headers.ContentType?.MediaType);
    }
    
    [Fact]
    public async Task SearchNews_ShouldReturnOkResult()
    {
        // Arrange
        var client = _factory.CreateClient();
        
        // Act
        var response = await client.GetAsync("/api/news/search?query=科技");
        
        // Assert
        response.EnsureSuccessStatusCode();
        Assert.Equal("application/json", response.Content.Headers.ContentType?.MediaType);
    }
}
```

## 部署配置

### 环境变量

```json
// appsettings.json
{
  "InfoNews": {
    "BaseUrl": "https://api.infonews.com",
    "ApiKey": "your-api-key-here",
    "CacheTimeout": 300,
    "EnableRetry": true,
    "MaxRetries": 3
  }
}
```

### Docker 配置

```dockerfile
FROM mcr.microsoft.com/dotnet/aspnet:6.0 AS base
WORKDIR /app
EXPOSE 80
EXPOSE 443

FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build
WORKDIR /src
COPY ["YourApp.csproj", "./"]
RUN dotnet restore "./YourApp.csproj"
COPY . .
WORKDIR "/src/./"
RUN dotnet build "YourApp.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "YourApp.csproj" -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "YourApp.dll"]
```

### Kubernetes 配置

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: infonews-app
spec:
  replicas: 3
  selector:
    matchLabels:
      app: infonews-app
  template:
    metadata:
      labels:
        app: infonews-app
    spec:
      containers:
      - name: infonews-app
        image: your-registry/infonews-app:latest
        ports:
        - containerPort: 80
        env:
        - name: INFONEWS__BASEURL
          value: "https://api.infonews.com"
        - name: INFONEWS__APIKEY
          valueFrom:
            secretKeyRef:
              name: infonews-secret
              key: api-key
        resources:
          requests:
            memory: "128Mi"
            cpu: "100m"
          limits:
            memory: "256Mi"
            cpu: "200m"
---
apiVersion: v1
kind: Service
metadata:
  name: infonews-service
spec:
  selector:
    app: infonews-app
  ports:
  - protocol: TCP
    port: 80
    targetPort: 80
  type: LoadBalancer
```

## 要求

- **.NET**: 6.0+
- **C#**: 10.0+
- **平台**: Windows、macOS、Linux

## 常见问题

### Q: 如何处理连接超时？

A: 可以配置 HTTP 客户端超时：

```csharp
builder.Services.AddHttpClient<DefaultApi>(client =>
{
    client.Timeout = TimeSpan.FromSeconds(30);
});
```

### Q: 如何启用请求日志？

A: 可以使用 HttpClient 日志记录：

```csharp
builder.Services.AddHttpClient<DefaultApi>()
    .AddHttpMessageHandler<LoggingHandler>();

public class LoggingHandler : DelegatingHandler
{
    private readonly ILogger<LoggingHandler> _logger;
    
    public LoggingHandler(ILogger<LoggingHandler> logger)
    {
        _logger = logger;
    }
    
    protected override async Task<HttpResponseMessage> SendAsync(
        HttpRequestMessage request, CancellationToken cancellationToken)
    {
        _logger.LogInformation("发送请求: {Method} {Uri}", 
            request.Method, request.RequestUri);
        
        var response = await base.SendAsync(request, cancellationToken);
        
        _logger.LogInformation("收到响应: {StatusCode}", response.StatusCode);
        
        return response;
    }
}
```

## 更多资源

- [完整 API 文档](../api/openapi.md)
- [.NET 官方文档](https://docs.microsoft.com/dotnet/)
- [ASP.NET Core 文档](https://docs.microsoft.com/aspnet/core/)
- [GitHub 仓库](https://github.com/infonity-ai/InfoNews)
- [问题反馈](https://github.com/infonity-ai/InfoNews/issues)
