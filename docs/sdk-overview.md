---
sidebar_position: 1
---

# SDK 概览

InfoNews 提供多平台客户端 SDK，让开发者能够轻松集成新闻聚合服务到各种应用中。

## 支持的平台

| 平台 | 语言 | 版本 | 状态 | 文档 |
|------|------|------|------|------|
| iOS | Swift | 1.0.0 | ✅ 可用 | [iOS SDK](./ios-sdk.md) |
| Android | Kotlin | 1.0.0 | ✅ 可用 | [Android SDK](./android-sdk.md) |
| Flutter | Dart | 1.0.0 | ✅ 可用 | [Flutter SDK](./flutter-sdk.md) |
| Web/Node.js | TypeScript | 1.0.0 | ✅ 可用 | [TypeScript SDK](./typescript-sdk.md) |
| .NET | C# | 1.0.0 | ✅ 可用 | [.NET SDK](./dotnet-sdk.md) |

## 核心特性

所有 SDK 都提供以下核心功能：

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

## 移动端优化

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

## 车机系统支持

### 🚗 Android Auto / CarPlay
- 车载界面适配
- 语音交互支持
- 驾驶安全优化

### 🎤 语音功能
- 语音播报新闻
- 语音搜索
- 免手操作

## 安全特性

### 🔐 数据安全
- TLS 证书绑定
- 请求签名验证
- 安全存储 API Key

### 🛡️ 隐私保护
- 最小化数据收集
- 本地数据加密
- 用户隐私控制

## 快速开始

### 1. 选择平台

根据你的开发需求选择对应的 SDK：

- **移动应用**: 选择 [iOS SDK](./ios-sdk.md) 或 [Android SDK](./android-sdk.md)
- **跨平台应用**: 选择 [Flutter SDK](./flutter-sdk.md)
- **Web 应用**: 选择 [TypeScript SDK](./typescript-sdk.md)
- **服务端应用**: 选择 [.NET SDK](./dotnet-sdk.md)

### 2. 安装 SDK

每个平台都有对应的包管理器安装方式：

```bash
# iOS (Swift Package Manager)
# 在 Xcode 中添加包依赖

# Android (Gradle)
implementation 'com.infonews:infonews-sdk:1.0.0'

# Flutter (pub.dev)
flutter pub add infonews_sdk

# TypeScript (npm)
npm install infonews-sdk

# .NET (NuGet)
dotnet add package InfoNews.SDK
```

### 3. 初始化客户端

```swift
// iOS (Swift)
import InfoNewsSDK

let client = DefaultAPI()
let articles = try await client.getArticles()
```

```kotlin
// Android (Kotlin)
import com.infonews.sdk.DefaultApi

val client = DefaultApi()
val articles = client.getArticles()
```

```dart
// Flutter (Dart)
import 'package:infonews_sdk/api.dart';

final client = DefaultApi();
final articles = await client.getArticles();
```

```typescript
// TypeScript
import { DefaultApi } from 'infonews-sdk';

const client = new DefaultApi();
const articles = await client.getArticles();
```

```csharp
// .NET (C#)
using InfoNews.SDK.Client;

var client = new DefaultApi();
var articles = await client.GetArticlesAsync();
```

## 配置选项

所有 SDK 都支持以下配置：

### 基础配置
```json
{
  "baseUrl": "https://api.infonews.com",
  "apiKey": "your-api-key-here",
  "timeout": 30000,
  "enableRetry": true,
  "maxRetries": 3
}
```

### 高级配置
```json
{
  "enableCache": true,
  "cacheTimeout": 300000,
  "enableOffline": true,
  "enableLogging": true,
  "logLevel": "info"
}
```

## 开发流程

### 1. 获取 API Key

首先需要在 InfoNews 开发者控制台获取 API Key：

1. 访问 [开发者控制台](https://console.infonews.com)
2. 注册或登录账户
3. 创建新的应用
4. 获取 API Key

### 2. 集成 SDK

按照对应平台的文档集成 SDK 到你的项目中。

### 3. 测试集成

使用健康检查接口测试 API 连接：

```bash
curl -H "X-API-Key: your-api-key" https://api.infonews.com/health
```

### 4. 实现功能

根据业务需求实现相应的新闻功能。

## 最佳实践

### 🚀 性能优化
- 使用分页加载大量数据
- 实现本地缓存减少网络请求
- 使用图片懒加载和压缩

### 🔧 错误处理
- 实现全局错误处理机制
- 提供友好的用户错误提示
- 记录详细的错误日志

### 📊 监控和分析
- 集成性能监控
- 记录用户行为分析
- 监控 API 调用频率

### 🔒 安全考虑
- 安全存储 API Key
- 使用 HTTPS 传输
- 验证服务器证书

## 示例项目

我们提供了完整的示例项目，展示如何在不同平台中集成 InfoNews SDK：

- [iOS 示例应用](https://github.com/infonity-ai/InfoNews-iOS-Example)
- [Android 示例应用](https://github.com/infonity-ai/InfoNews-Android-Example)
- [Flutter 示例应用](https://github.com/infonity-ai/InfoNews-Flutter-Example)
- [React 示例应用](https://github.com/infonity-ai/InfoNews-React-Example)
- [.NET 示例应用](https://github.com/infonity-ai/InfoNews-DotNet-Example)

## 技术支持

如果在使用过程中遇到问题，可以通过以下方式获取帮助：

- 📚 [完整 API 文档](../api/openapi.md)
- 🏗️ [系统架构文档](../architecture/overview.md)
- 💬 [GitHub 讨论区](https://github.com/infonity-ai/InfoNews/discussions)
- 🐛 [问题反馈](https://github.com/infonity-ai/InfoNews/issues)
- 📧 [技术支持邮箱](mailto:support@infonews.com)

## 版本更新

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

## 贡献指南

我们欢迎社区贡献！如果你想为 InfoNews SDK 做出贡献：

1. Fork 项目仓库
2. 创建功能分支
3. 提交你的改动
4. 发起 Pull Request

详细的贡献指南请参考 [CONTRIBUTING.md](https://github.com/infonity-ai/InfoNews/blob/main/CONTRIBUTING.md)。
