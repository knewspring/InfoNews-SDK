---
sidebar_position: 1
---

# 欢迎使用 InfoNews SDK

InfoNews SDK 是一套多平台客户端 SDK，为开发者提供简单易用的 API 接口，让您能够轻松集成新闻聚合服务到各种应用中。

## 🚀 快速开始

### 1. 选择您的平台

InfoNews SDK 支持以下平台：

| 平台 | 语言 | 包管理器 | 文档 |
|------|------|----------|------|
| **iOS** | Swift 5+ | Swift Package Manager | [iOS SDK](./sdk/ios-sdk.md) |
| **Android** | Kotlin | Maven Central | [Android SDK](./sdk/android-sdk.md) |
| **Flutter** | Dart 3+ | pub.dev | [Flutter SDK](./sdk/flutter-sdk.md) |
| **Web/Node.js** | TypeScript | npm | [TypeScript SDK](./sdk/typescript-sdk.md) |
| **.NET** | C# 10+ | NuGet | [.NET SDK](./sdk/dotnet-sdk.md) |

### 2. 安装 SDK

根据您选择的平台，使用相应的包管理器安装 SDK：

```bash
# iOS (Swift Package Manager)
# 在 Xcode 中添加包依赖

# Android (Gradle)
implementation 'com.infonews:sdk:1.0.0'

# Flutter (pub.dev)
flutter pub add infonews_sdk

# TypeScript (npm)
npm install @infonews/sdk

# .NET (NuGet)
dotnet add package InfoNews.SDK
```

### 3. 获取 API Key

在开始之前，您需要获取 InfoNews API Key：

1. 访问 [InfoNews 开发者控制台](https://console.infonews.com)
2. 注册或登录您的账户
3. 创建新的应用
4. 获取您的 API Key

### 4. 初始化客户端

```swift
// iOS (Swift)
import InfoNewsSDK

let client = InfoNewsAPI(apiKey: "your-api-key")
```

```kotlin
// Android (Kotlin)
import com.infonews.sdk.InfoNewsAPI

val client = InfoNewsAPI("your-api-key")
```

```dart
// Flutter (Dart)
import 'package:infonews_sdk/infonews_sdk.dart';

final client = InfoNewsAPI(apiKey: 'your-api-key');
```

```typescript
// TypeScript
import { InfoNewsAPI } from '@infonews/sdk';

const client = new InfoNewsAPI({
  apiKey: 'your-api-key'
});
```

```csharp
// .NET (C#)
using InfoNews.SDK;

var client = new InfoNewsAPI("your-api-key");
```

### 5. 获取新闻数据

```swift
// iOS (Swift)
Task {
    do {
        let articles = try await client.getArticles(page: 1, limit: 20)
        print("获取到 \(articles.data.count) 篇文章")
    } catch {
        print("错误: \(error)")
    }
}
```

```kotlin
// Android (Kotlin)
lifecycleScope.launch {
    try {
        val articles = client.getArticles(page = 1, limit = 20)
        println("获取到 ${articles.data.size} 篇文章")
    } catch (e: Exception) {
        println("错误: ${e.message}")
    }
}
```

```dart
// Flutter (Dart)
try {
  final articles = await client.getArticles(page: 1, limit: 20);
  print('获取到 ${articles.data.length} 篇文章');
} catch (error) {
  print('错误: $error');
}
```

```typescript
// TypeScript
try {
  const articles = await client.getArticles({ page: 1, limit: 20 });
  console.log(`获取到 ${articles.data.length} 篇文章`);
} catch (error) {
  console.error('错误:', error);
}
```

```csharp
// .NET (C#)
try
{
    var articles = await client.GetArticlesAsync(page: 1, limit: 20);
    Console.WriteLine($"获取到 {articles.Data.Count} 篇文章");
}
catch (Exception ex)
{
    Console.WriteLine($"错误: {ex.Message}");
}
```

## ✨ 核心功能

### 📰 新闻管理
- 获取文章列表（支持分页和筛选）
- 获取单篇文章详情
- 全文搜索功能
- 分类和标签筛选

### 🌐 多语言支持
- 获取文章翻译
- 请求文章翻译
- 多语言内容管理

### 👤 用户服务
- 用户偏好设置
- 个性化新闻推荐
- 用户反馈提交

### 🔧 技术特性
- **认证**: API Key 认证
- **错误处理**: 统一的错误处理机制
- **重试机制**: 自动重试失败的请求
- **缓存**: 支持本地缓存和离线访问
- **日志**: 详细的请求和错误日志

## 📱 移动端优化

### 🔋 电池优化
- 智能同步策略
- 省电模式适配
- 后台任务管理

### 📶 网络优化
- 弱网络环境适配
- 请求去重和合并
- 断点续传支持

### 💾 离线支持
- 本地数据缓存
- 离线阅读功能
- 同步状态管理

## 🚗 车机系统支持

### 🚗 Android Auto / CarPlay
- 车载界面适配
- 语音交互支持
- 驾驶安全优化

### 🎤 语音功能
- 语音播报新闻
- 语音搜索
- 免手操作

## 🔐 安全特性

### 🔐 数据安全
- TLS 证书绑定
- 请求签名验证
- 安全存储 API Key

### 🛡️ 隐私保护
- 最小化数据收集
- 本地数据加密
- 用户隐私控制

## 📚 学习资源

### 📖 文档
- [SDK 概览](./sdk/sdk-overview.md) - 了解所有 SDK 的通用特性
- [平台文档](./sdk/) - 查看特定平台的详细文档
- [功能指南](./guides/) - 学习如何使用各种功能
- [最佳实践](./best-practices/) - 了解开发最佳实践

### 🎯 示例项目
我们提供了完整的示例项目，展示如何在不同平台中集成 InfoNews SDK：

- [iOS 示例应用](https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/ios-example)
- [Android 示例应用](https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/android-example)
- [Flutter 示例应用](https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/flutter-example)
- [Web 示例应用](https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/web-example)
- [.NET 示例应用](https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/dotnet-example)

### 🎓 教程
- [快速开始指南](./guides/getting-started.md)
- [认证配置](./guides/authentication.md)
- [错误处理](./guides/error-handling.md)
- [性能优化](./guides/performance.md)

## 🤝 社区支持

### 💬 获取帮助
- 📚 [完整 API 文档](https://docs.infonews.com/docs/api/openapi)
- 🏗️ [系统架构文档](https://docs.infonews.com/docs/architecture/overview)
- 💬 [GitHub 讨论区](https://github.com/infonity-ai/InfoNews-SDK/discussions)
- 🐛 [问题反馈](https://github.com/infonity-ai/InfoNews-SDK/issues)
- 📧 [技术支持邮箱](mailto:support@infonews.com)

### 🌟 贡献
我们欢迎社区贡献！如果您想为 InfoNews SDK 做出贡献：

1. Fork 项目仓库
2. 创建功能分支
3. 提交您的改动
4. 发起 Pull Request

详细的贡献指南请参考 [贡献指南](./contributing/overview.md)。

## 📈 版本信息

### 当前版本: v1.0.0

#### 新特性
- 支持 5 种主流开发平台
- 完整的新闻管理 API
- 多语言翻译支持
- 移动端和车机优化

#### 下个版本计划 (v1.1.0)
- GraphQL 支持
- 更多语言 SDK (Python, Go, Java)
- 高级搜索功能
- 实时推送增强

---

**🎉 开始使用 InfoNews SDK，构建下一代新闻应用！**

选择您的平台，查看对应的详细文档，开始您的开发之旅。




