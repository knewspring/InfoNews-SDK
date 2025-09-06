---
sidebar_position: 3
---

# Android SDK

基于 Kotlin 和 Retrofit 的 InfoNews API 客户端 SDK，专为 Android 应用开发设计。

## 安装

### Gradle

在你的 `build.gradle` 文件中添加依赖：

```kotlin
dependencies {
    implementation 'com.infonews:infonews-sdk:1.0.0'
}
```

### Maven

```xml
<dependency>
    <groupId>com.infonews</groupId>
    <artifactId>infonews-sdk</artifactId>
    <version>1.0.0</version>
</dependency>
```

## 基本用法

### 初始化客户端

```kotlin
import com.infonews.sdk.DefaultApi
import com.infonews.sdk.infrastructure.ApiClient

// 配置 API 客户端
val apiClient = ApiClient().apply {
    setBasePath("https://api.infonews.com")
    addDefaultHeader("X-API-Key", "your-api-key-here")
}

// 创建 API 实例
val newsApi = DefaultApi(apiClient)
```

### 获取新闻文章

```kotlin
import kotlinx.coroutines.*

// 在协程中获取文章列表
lifecycleScope.launch {
    try {
        val response = newsApi.apiV1ArticlesGet(
            page = 1,
            limit = 20,
            category = "technology"
        )
        
        response.data?.let { articles ->
            // 处理文章列表
            articles.forEach { article ->
                println("标题: ${article.title}")
                println("分类: ${article.category}")
            }
        }
    } catch (e: Exception) {
        Log.e("InfoNews", "获取文章失败", e)
    }
}
```

### 搜索文章

```kotlin
lifecycleScope.launch {
    try {
        val searchResults = newsApi.apiV1ArticlesSearchGet(
            query = "人工智能",
            language = "zh-CN",
            page = 1,
            limit = 10
        )
        
        searchResults.data?.let { articles ->
            println("找到 ${articles.size} 篇相关文章")
        }
    } catch (e: Exception) {
        Log.e("InfoNews", "搜索失败", e)
    }
}
```

## 异步处理

### 使用 Kotlin 协程

```kotlin
import kotlinx.coroutines.flow.*

class NewsRepository {
    private val newsApi = DefaultApi(apiClient)
    
    // 使用 Flow 处理数据流
    fun getNewsFlow(category: String): Flow<List<Article>> = flow {
        val response = newsApi.apiV1ArticlesGet(category = category)
        response.data?.let { emit(it) }
    }.flowOn(Dispatchers.IO)
    
    // 分页加载
    suspend fun loadMoreNews(page: Int): List<Article>? {
        return try {
            val response = newsApi.apiV1ArticlesGet(page = page, limit = 20)
            response.data
        } catch (e: Exception) {
            Log.e("NewsRepository", "加载更多新闻失败", e)
            null
        }
    }
}
```

## 错误处理

```kotlin
import com.infonews.sdk.infrastructure.ApiException

try {
    val article = newsApi.apiV1ArticlesIdGet("article-id")
} catch (e: ApiException) {
    when (e.code) {
        401 -> {
            // API Key 无效
            Log.e("InfoNews", "认证失败，请检查 API Key")
        }
        404 -> {
            // 文章不存在
            Log.e("InfoNews", "文章未找到")
        }
        429 -> {
            // 速率限制
            Log.e("InfoNews", "请求过于频繁，请稍后重试")
        }
        else -> {
            Log.e("InfoNews", "API 错误: ${e.message}")
        }
    }
} catch (e: Exception) {
    Log.e("InfoNews", "网络错误", e)
}
```

## 移动端优化

### 离线缓存

```kotlin
import android.content.Context
import androidx.room.*

// 本地数据库实体
@Entity(tableName = "cached_articles")
data class CachedArticle(
    @PrimaryKey val id: String,
    val title: String,
    val content: String,
    val category: String,
    val publishedAt: String,
    val cachedAt: Long = System.currentTimeMillis()
)

// 缓存管理器
class NewsCache(context: Context) {
    private val db = Room.databaseBuilder(
        context,
        NewsDatabase::class.java,
        "news_cache"
    ).build()
    
    suspend fun cacheArticles(articles: List<Article>) {
        val cachedArticles = articles.map { article ->
            CachedArticle(
                id = article.id ?: "",
                title = article.title ?: "",
                content = article.content ?: "",
                category = article.category ?: "",
                publishedAt = article.publishedAt?.toString() ?: ""
            )
        }
        db.articleDao().insertAll(cachedArticles)
    }
    
    suspend fun getCachedArticles(): List<CachedArticle> {
        return db.articleDao().getAllCached()
    }
}
```

### 网络状态处理

```kotlin
import android.net.ConnectivityManager
import android.net.NetworkCapabilities

class NetworkAwareNewsRepository(
    private val context: Context,
    private val newsApi: DefaultApi,
    private val cache: NewsCache
) {
    
    suspend fun getNews(category: String): List<Article> {
        return if (isNetworkAvailable()) {
            try {
                val response = newsApi.apiV1ArticlesGet(category = category)
                response.data?.let { articles ->
                    // 缓存到本地
                    cache.cacheArticles(articles)
                    articles
                } ?: getCachedNews()
            } catch (e: Exception) {
                Log.w("NewsRepository", "网络请求失败，使用缓存数据", e)
                getCachedNews()
            }
        } else {
            getCachedNews()
        }
    }
    
    private fun isNetworkAvailable(): Boolean {
        val connectivityManager = context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        val network = connectivityManager.activeNetwork ?: return false
        val capabilities = connectivityManager.getNetworkCapabilities(network) ?: return false
        return capabilities.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
    }
    
    private suspend fun getCachedNews(): List<Article> {
        return cache.getCachedArticles().map { cached ->
            Article(
                id = cached.id,
                title = cached.title,
                content = cached.content,
                category = cached.category,
                publishedAt = cached.publishedAt
            )
        }
    }
}
```

### 电池优化

```kotlin
import android.os.PowerManager

class BatteryOptimizedNewsService(
    private val context: Context,
    private val newsRepository: NewsRepository
) {
    
    fun scheduleNewsSync() {
        val powerManager = context.getSystemService(Context.POWER_SERVICE) as PowerManager
        
        if (powerManager.isPowerSaveMode) {
            // 省电模式下减少同步频率
            scheduleReducedSync()
        } else {
            // 正常模式下正常同步
            scheduleNormalSync()
        }
    }
    
    private fun scheduleReducedSync() {
        // 每2小时同步一次
        WorkManager.getInstance(context)
            .enqueueUniquePeriodicWork(
                "news_sync_battery_save",
                ExistingPeriodicWorkPolicy.REPLACE,
                PeriodicWorkRequestBuilder<NewsSyncWorker>(2, TimeUnit.HOURS).build()
            )
    }
    
    private fun scheduleNormalSync() {
        // 每30分钟同步一次
        WorkManager.getInstance(context)
            .enqueueUniquePeriodicWork(
                "news_sync_normal",
                ExistingPeriodicWorkPolicy.REPLACE,
                PeriodicWorkRequestBuilder<NewsSyncWorker>(30, TimeUnit.MINUTES).build()
            )
    }
}
```

## 安全特性

### 证书绑定

```kotlin
import okhttp3.CertificatePinner
import okhttp3.OkHttpClient

val certificatePinner = CertificatePinner.Builder()
    .add("api.infonews.com", "sha256/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=")
    .build()

val secureClient = OkHttpClient.Builder()
    .certificatePinner(certificatePinner)
    .build()

val apiClient = ApiClient(httpClient = secureClient)
```

### 请求签名

```kotlin
import javax.crypto.Mac
import javax.crypto.spec.SecretKeySpec
import java.util.*

class SecureApiClient(private val apiKey: String, private val secretKey: String) {
    
    fun createSignedRequest(endpoint: String, timestamp: Long): Map<String, String> {
        val signature = generateSignature(endpoint, timestamp)
        
        return mapOf(
            "X-API-Key" to apiKey,
            "X-Timestamp" to timestamp.toString(),
            "X-Signature" to signature
        )
    }
    
    private fun generateSignature(endpoint: String, timestamp: Long): String {
        val data = "$endpoint:$timestamp"
        val mac = Mac.getInstance("HmacSHA256")
        val secretKeySpec = SecretKeySpec(secretKey.toByteArray(), "HmacSHA256")
        mac.init(secretKeySpec)
        val signature = mac.doFinal(data.toByteArray())
        return Base64.getEncoder().encodeToString(signature)
    }
}
```

## 监控和日志

### 集成日志记录

```kotlin
import okhttp3.logging.HttpLoggingInterceptor

class LoggingConfig {
    companion object {
        fun createLoggingInterceptor(isDebug: Boolean): HttpLoggingInterceptor {
            val interceptor = HttpLoggingInterceptor { message ->
                Log.d("InfoNews-HTTP", message)
            }
            
            interceptor.level = if (isDebug) {
                HttpLoggingInterceptor.Level.BODY
            } else {
                HttpLoggingInterceptor.Level.BASIC
            }
            
            return interceptor
        }
    }
}

// 在 ApiClient 中使用
val apiClient = ApiClient(
    httpClient = OkHttpClient.Builder()
        .addInterceptor(LoggingConfig.createLoggingInterceptor(BuildConfig.DEBUG))
        .build()
)
```

### 性能监控

```kotlin
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope

class NewsViewModel(
    private val newsRepository: NewsRepository,
    private val analytics: Analytics
) : ViewModel() {
    
    fun loadNews(category: String) {
        viewModelScope.launch {
            val startTime = System.currentTimeMillis()
            
            try {
                val articles = newsRepository.getNews(category)
                val loadTime = System.currentTimeMillis() - startTime
                
                // 记录性能指标
                analytics.trackEvent("news_load_success", mapOf(
                    "category" to category,
                    "load_time_ms" to loadTime,
                    "article_count" to articles.size
                ))
                
                _articles.value = articles
            } catch (e: Exception) {
                val loadTime = System.currentTimeMillis() - startTime
                
                analytics.trackEvent("news_load_error", mapOf(
                    "category" to category,
                    "load_time_ms" to loadTime,
                    "error" to e.message
                ))
                
                _error.value = e.message
            }
        }
    }
}
```

## 车机系统集成

### Android Auto 支持

```kotlin
import androidx.car.app.CarAppService
import androidx.car.app.Session

class InfoNewsCarAppService : CarAppService() {
    override fun createHostValidator(): HostValidator {
        return HostValidator.ALLOW_ALL_HOSTS_VALIDATOR
    }

    override fun onCreateSession(): Session {
        return InfoNewsCarSession()
    }
}

class InfoNewsCarSession : Session() {
    private val newsApi = DefaultApi(createCarOptimizedClient())
    
    private fun createCarOptimizedClient(): ApiClient {
        return ApiClient(
            httpClient = OkHttpClient.Builder()
                .connectTimeout(5, TimeUnit.SECONDS)
                .readTimeout(10, TimeUnit.SECONDS)
                .writeTimeout(10, TimeUnit.SECONDS)
                .build()
        )
    }
    
    override fun onCreateScreen(intent: Intent): Screen {
        return NewsListScreen(carContext, newsApi)
    }
}
```

### 语音交互

```kotlin
import android.speech.tts.TextToSpeech

class VoiceNewsReader(
    private val context: Context,
    private val newsApi: DefaultApi
) : TextToSpeech.OnInitListener {
    
    private lateinit var tts: TextToSpeech
    
    init {
        tts = TextToSpeech(context, this)
    }
    
    override fun onInit(status: Int) {
        if (status == TextToSpeech.SUCCESS) {
            tts.language = Locale.CHINESE
        }
    }
    
    suspend fun readLatestNews(category: String) {
        try {
            val response = newsApi.apiV1ArticlesGet(
                category = category,
                limit = 5
            )
            
            response.data?.forEach { article ->
                val text = "新闻标题：${article.title}。新闻摘要：${article.summary}"
                tts.speak(text, TextToSpeech.QUEUE_ADD, null, article.id)
            }
        } catch (e: Exception) {
            tts.speak("获取新闻失败，请稍后重试", TextToSpeech.QUEUE_FLUSH, null, null)
        }
    }
}
```

## 测试

### 单元测试

```kotlin
import org.junit.Test
import org.junit.Assert.*
import org.mockito.Mockito.*

class NewsApiTest {
    
    @Test
    fun `test get articles success`() = runTest {
        // 模拟 API 响应
        val mockApi = mock(DefaultApi::class.java)
        val expectedArticles = listOf(
            Article(id = "1", title = "测试文章", category = "tech")
        )
        val response = ArticleListResponse(
            success = true,
            data = expectedArticles,
            meta = PageMeta(page = 1, limit = 20, total = 1)
        )
        
        `when`(mockApi.apiV1ArticlesGet(any(), any(), any())).thenReturn(response)
        
        // 执行测试
        val result = mockApi.apiV1ArticlesGet(page = 1, limit = 20)
        
        // 验证结果
        assertTrue(result.success ?: false)
        assertEquals(1, result.data?.size)
        assertEquals("测试文章", result.data?.first()?.title)
    }
}
```

### 集成测试

```kotlin
import androidx.test.ext.junit.runners.AndroidJUnit4
import org.junit.Test
import org.junit.runner.RunWith

@RunWith(AndroidJUnit4::class)
class NewsApiIntegrationTest {
    
    @Test
    fun testRealApiCall() = runTest {
        val apiClient = ApiClient().apply {
            setBasePath("https://api.infonews.com")
            addDefaultHeader("X-API-Key", "test-api-key")
        }
        
        val newsApi = DefaultApi(apiClient)
        
        try {
            val response = newsApi.healthGet()
            assertEquals("ok", response.status)
        } catch (e: Exception) {
            // 网络错误或服务不可用
            assertTrue("API 服务不可用", e is ApiException)
        }
    }
}
```

## 要求

- **Android**: API 21+ (Android 5.0)
- **Kotlin**: 1.6+
- **Java**: 8+
- **Gradle**: 7.0+

## 权限

在 `AndroidManifest.xml` 中添加必要权限：

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```

## 混淆配置

在 `proguard-rules.pro` 中添加：

```
# InfoNews SDK
-keep class com.infonews.sdk.** { *; }
-keep class com.infonews.sdk.model.** { *; }

# Retrofit
-keepattributes Signature, InnerClasses, EnclosingMethod
-keepattributes RuntimeVisibleAnnotations, RuntimeVisibleParameterAnnotations
-keepclassmembers,allowshrinking,allowobfuscation interface * {
    @retrofit2.http.* <methods>;
}

# OkHttp
-dontwarn okhttp3.**
-dontwarn okio.**
```

## 常见问题

### Q: 如何处理网络超时？

A: 可以在创建 ApiClient 时配置超时时间：

```kotlin
val httpClient = OkHttpClient.Builder()
    .connectTimeout(30, TimeUnit.SECONDS)
    .readTimeout(60, TimeUnit.SECONDS)
    .writeTimeout(60, TimeUnit.SECONDS)
    .build()

val apiClient = ApiClient(httpClient = httpClient)
```

### Q: 如何启用请求重试？

A: 可以添加重试拦截器：

```kotlin
class RetryInterceptor(private val maxRetries: Int = 3) : Interceptor {
    override fun intercept(chain: Interceptor.Chain): Response {
        var response = chain.proceed(chain.request())
        var retryCount = 0
        
        while (!response.isSuccessful && retryCount < maxRetries) {
            retryCount++
            response.close()
            response = chain.proceed(chain.request())
        }
        
        return response
    }
}

val httpClient = OkHttpClient.Builder()
    .addInterceptor(RetryInterceptor(3))
    .build()
```

## 更多资源

- [完整 API 文档](../api/openapi.md)
- [GitHub 仓库](https://github.com/infonity-ai/InfoNews)
- [问题反馈](https://github.com/infonity-ai/InfoNews/issues)
