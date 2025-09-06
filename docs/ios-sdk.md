---
id: ios-sdk
title: iOS SDK
sidebar_label: iOS (Swift)
---

# InfoNews iOS SDK

基于 Swift 5 和 Combine 的 InfoNews API 客户端 SDK，专为 iOS 13.0+ 设计。

## 🚀 特性

- **Swift 5**: 使用最新的 Swift 语言特性
- **Combine**: 原生响应式编程支持
- **async/await**: iOS 15+ 异步编程支持
- **Swift Package Manager**: 现代化的依赖管理
- **iOS 13+**: 广泛的设备兼容性

## 📦 安装

### Swift Package Manager

在 Xcode 项目中添加依赖：

1. 选择项目 → Package Dependencies
2. 点击 "+" 按钮
3. 输入仓库 URL: `https://github.com/infonity-ai/InfoNews-iOS-SDK.git`
4. 选择版本规则: `Up to Next Major Version`
5. 点击 "Add Package"

或者在 `Package.swift` 中手动添加：

```swift
dependencies: [
    .package(url: "https://github.com/infonity-ai/InfoNews-iOS-SDK.git", from: "1.0.0")
]
```

## 🔧 基础用法

### 初始化客户端

```swift
import InfoNewsSDK

// 基础初始化
let client = InfoNewsAPI(apiKey: "your-api-key")

// 高级配置
let client = InfoNewsAPI(
    apiKey: "your-api-key",
    baseURL: "https://api.infonews.com",
    timeout: 30,
    enableLogging: true
)
```

### 获取文章列表

```swift
// 使用 async/await (iOS 15+)
Task {
    do {
        let articles = try await client.getArticles(
            page: 1,
            limit: 20,
            channelId: "tech",
            category: "科技"
        )
        
        DispatchQueue.main.async {
            self.articles = articles.data
            self.tableView.reloadData()
        }
    } catch {
        DispatchQueue.main.async {
            self.showError(error)
        }
    }
}

// 使用 Combine
client.getArticles(page: 1, limit: 20)
    .receive(on: DispatchQueue.main)
    .sink(
        receiveCompletion: { completion in
            if case .failure(let error) = completion {
                self.showError(error)
            }
        },
        receiveValue: { articles in
            self.articles = articles.data
            self.tableView.reloadData()
        }
    )
    .store(in: &cancellables)
```

### 搜索文章

```swift
Task {
    do {
        let results = try await client.searchArticles(
            query: "人工智能",
            page: 1,
            limit: 20,
            startDate: "2024-01-01",
            endDate: "2024-12-31",
            sort: .relevance,
            order: .desc
        )
        
        print("找到 \(results.data.count) 篇文章")
        print("搜索关键词: \(results.query)")
    } catch {
        print("搜索失败: \(error)")
    }
}
```

### 获取频道信息

```swift
Task {
    do {
        let channels = try await client.getChannels(
            page: 1,
            limit: 50,
            sourceId: "techcrunch",
            category: "科技",
            language: "zh-CN"
        )
        
        print("获取到 \(channels.data.count) 个频道")
    } catch {
        print("获取频道失败: \(error)")
    }
}
```

## 🔄 异步处理

### 并发请求

```swift
Task {
    async let articles = client.getArticles(page: 1, limit: 20)
    async let channels = client.getChannels(page: 1, limit: 20)
    async let stats = client.getStats()
    
    do {
        let (articlesResult, channelsResult, statsResult) = try await (articles, channels, stats)
        
        DispatchQueue.main.async {
            self.articles = articlesResult.data
            self.channels = channelsResult.data
            self.stats = statsResult.data
            self.updateUI()
        }
    } catch {
        DispatchQueue.main.async {
            self.showError(error)
        }
    }
}
```

### 错误处理

```swift
do {
    let articles = try await client.getArticles(page: 1, limit: 20)
    // 处理成功响应
} catch InfoNewsError.unauthorized {
    // 处理认证错误
    showLoginPrompt()
} catch InfoNewsError.rateLimited(let retryAfter) {
    // 处理速率限制
    showRateLimitMessage(retryAfter: retryAfter)
} catch InfoNewsError.networkError(let underlyingError) {
    // 处理网络错误
    showNetworkError(underlyingError)
} catch InfoNewsError.invalidResponse(let details) {
    // 处理响应错误
    showResponseError(details)
} catch {
    // 处理其他错误
    showGenericError(error)
}
```

## 📱 移动端优化

### 离线缓存

```swift
// 启用离线缓存
client.enableOfflineCache(
    maxSize: 100 * 1024 * 1024, // 100MB
    ttl: 3600 // 1小时
)

// 获取缓存的文章
let cachedArticles = client.getCachedArticles()

// 检查缓存状态
let cacheInfo = client.getCacheInfo()
print("缓存大小: \(cacheInfo.currentSize / 1024 / 1024)MB")
print("缓存命中率: \(cacheInfo.hitRate * 100)%")
```

### 弱网优化

```swift
// 设置网络条件
client.setNetworkCondition(.poor)

// 配置重试策略
client.setRetryPolicy(
    maxRetries: 3,
    backoffMultiplier: 2.0,
    initialDelay: 1.0
)

// 设置超时策略
client.setTimeoutPolicy(
    connectTimeout: 10,
    readTimeout: 30,
    writeTimeout: 30
)
```

### 电池优化

```swift
// 启用电池优化
client.enableBatteryOptimization(
    reduceBackgroundRequests: true,
    batchRequests: true,
    adaptivePolling: true
)

// 设置请求优先级
client.setRequestPriority(.low) // 后台请求
client.setRequestPriority(.high) // 用户主动请求
```

## 🔒 安全特性

### TLS 和证书固定

```swift
let client = InfoNewsAPI(
    apiKey: "your-api-key",
    enableCertificatePinning: true,
    allowedHosts: ["api.infonews.com"],
    minimumTLSVersion: .tls12
)
```

### 请求签名

```swift
client.setRequestSigner { request in
    // 添加自定义请求签名
    let timestamp = String(Int(Date().timeIntervalSince1970))
    let signature = generateSignature(request, timestamp: timestamp)
    
    request.setValue(timestamp, forHTTPHeaderField: "X-Timestamp")
    request.setValue(signature, forHTTPHeaderField: "X-Signature")
    
    return request
}
```

### 安全存储

```swift
// 使用 Keychain 存储敏感信息
client.enableSecureStorage(
    useKeychain: true,
    keychainService: "com.yourapp.infonews",
    keychainAccount: "api-key"
)
```

## 📊 监控和日志

### 日志配置

```swift
// 设置日志级别
client.setLogLevel(.debug)

// 自定义日志处理器
client.setLogHandler { level, message, metadata in
    // 集成到你的日志系统
    Logger.log(level: level, message: message, metadata: metadata)
}
```

### 性能监控

```swift
// 设置性能指标回调
client.setMetricsCallback { metrics in
    // 上报性能指标
    Analytics.track("api_request", properties: [
        "endpoint": metrics.endpoint,
        "duration": metrics.duration,
        "status_code": metrics.statusCode,
        "cache_hit": metrics.cacheHit
    ])
}
```

### 网络监控

```swift
// 监控网络状态变化
client.setNetworkMonitor { status in
    switch status {
    case .connected:
        print("网络已连接")
    case .disconnected:
        print("网络已断开")
    case .poor:
        print("网络质量较差")
    }
}
```

## 🚗 车机系统集成

### MQTT 实时推送

```swift
// 启用 MQTT 推送
client.enableMQTTPush(
    broker: "mqtt.infonews.com",
    port: 1883,
    topics: ["infonews/tech/articles", "infonews/breaking-news"],
    qos: .atLeastOnce
)

// 设置推送消息处理器
client.setPushMessageHandler { message in
    // 处理实时推送消息
    handleBreakingNews(message)
}

// 订阅特定频道
client.subscribeToChannel("tech") { articles in
    // 处理频道更新
    updateChannelContent(articles)
}
```

### 车规级安全

```swift
// 启用车规级安全特性
client.enableAutomotiveSecurity(
    enableCertificatePinning: true,
    enableSecureStorage: true,
    enableAuditLogging: true,
    enableTamperDetection: true
)
```

## 🧪 测试

### 单元测试

```swift
import XCTest
@testable import InfoNewsSDK

class InfoNewsAPITests: XCTestCase {
    var client: InfoNewsAPI!
    
    override func setUp() {
        super.setUp()
        client = InfoNewsAPI(apiKey: "test-api-key")
    }
    
    func testGetArticles() async throws {
        let articles = try await client.getArticles(page: 1, limit: 10)
        XCTAssertNotNil(articles)
        XCTAssertEqual(articles.data.count, 10)
    }
    
    func testSearchArticles() async throws {
        let results = try await client.searchArticles(query: "test")
        XCTAssertNotNil(results)
        XCTAssertEqual(results.query, "test")
    }
}
```

### 集成测试

```swift
class InfoNewsIntegrationTests: XCTestCase {
    func testFullWorkflow() async throws {
        let client = InfoNewsAPI(apiKey: "integration-test-key")
        
        // 获取频道
        let channels = try await client.getChannels(page: 1, limit: 5)
        XCTAssertFalse(channels.data.isEmpty)
        
        // 获取文章
        let channelId = channels.data.first!.id
        let articles = try await client.getArticles(channelId: channelId, page: 1, limit: 10)
        XCTAssertFalse(articles.data.isEmpty)
        
        // 搜索文章
        let searchQuery = articles.data.first!.title.components(separatedBy: " ").first!
        let searchResults = try await client.searchArticles(query: searchQuery)
        XCTAssertFalse(searchResults.data.isEmpty)
    }
}
```

## 📚 示例项目

完整的示例项目请参考：[InfoNews iOS Example](https://github.com/infonity-ai/InfoNews-iOS-Example)

## 🔗 相关链接

- [SDK 总览](./sdk-overview)
- [GitHub 仓库](https://github.com/infonity-ai/InfoNews-iOS-SDK)
- [问题反馈](https://github.com/infonity-ai/InfoNews-iOS-SDK/issues)

## 💬 技术支持

- 📧 邮箱: ios-support@infonews.com
- 🐛 问题反馈: [GitHub Issues](https://github.com/infonity-ai/InfoNews-iOS-SDK/issues)
- 💬 讨论区: [GitHub Discussions](https://github.com/infonity-ai/InfoNews-iOS-SDK/discussions)

---

**开始使用 InfoNews iOS SDK，构建下一代新闻应用！** 🚀
