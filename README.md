# InfoNews-SDK - 多平台客户端 SDK

[![Build Status](https://github.com/infonity-ai/InfoNews-SDK/workflows/CI/badge.svg)](https://github.com/infonity-ai/InfoNews-SDK/actions)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![SDK Docs](https://img.shields.io/badge/SDK-Docs-blue.svg)](https://docs.infonews.com/sdk)

InfoNews-SDK 是 InfoNews 生态系统的多平台客户端 SDK 集合，为开发者提供简单易用的 API 接口，支持 iOS、Android、Flutter、Web 和 .NET 平台。

## ✨ 支持的平台

| 平台 | 语言 | 版本 | 状态 | 包管理器 | 文档 |
|------|------|------|------|----------|------|
| **iOS** | Swift 5+ | 1.0.0 | ✅ 已发布 | [Swift Package](https://github.com/infonity-ai/InfoNews-SDK/tree/main/swift) | [iOS SDK](https://docs.infonews.com/sdk/ios) |
| **Android** | Kotlin | 1.0.0 | ✅ 已发布 | [Maven Central](https://github.com/infonity-ai/InfoNews-SDK/tree/main/kotlin) | [Android SDK](https://docs.infonews.com/sdk/android) |
| **Flutter** | Dart 3+ | 1.0.0 | ✅ 已发布 | [pub.dev](https://github.com/infonity-ai/InfoNews-SDK/tree/main/dart) | [Flutter SDK](https://docs.infonews.com/sdk/flutter) |
| **Web/Node.js** | TypeScript | 1.0.0 | ✅ 已发布 | [npm](https://github.com/infonity-ai/InfoNews-SDK/tree/main/typescript) | [TypeScript SDK](https://docs.infonews.com/sdk/typescript) |
| **.NET** | C# 10+ | 1.0.0 | ✅ 已发布 | [NuGet](https://github.com/infonity-ai/InfoNews-SDK/tree/main/csharp) | [.NET SDK](https://docs.infonews.com/sdk/dotnet) |

## 🚀 快速开始

### iOS (Swift)

```swift
import InfoNewsSDK

// 初始化 SDK
let client = InfoNewsClient(apiKey: "your-api-key")

// 获取新闻列表
client.articles.getArticles { result in
    switch result {
    case .success(let articles):
        print("获取到 \(articles.count) 篇文章")
    case .failure(let error):
        print("错误: \(error)")
    }
}
```

### Android (Kotlin)

```kotlin
import com.infonews.sdk.InfoNewsClient

// 初始化 SDK
val client = InfoNewsClient.Builder()
    .apiKey("your-api-key")
    .build()

// 获取新闻列表
client.articles.getArticles { result ->
    result.onSuccess { articles ->
        println("获取到 ${articles.size} 篇文章")
    }.onFailure { error ->
        println("错误: $error")
    }
}
```

### Flutter (Dart)

```dart
import 'package:infonews_sdk/infonews_sdk.dart';

// 初始化 SDK
final client = InfoNewsClient(apiKey: 'your-api-key');

// 获取新闻列表
try {
  final articles = await client.articles.getArticles();
  print('获取到 ${articles.length} 篇文章');
} catch (error) {
  print('错误: $error');
}
```

### Web/Node.js (TypeScript)

```typescript
import { InfoNewsClient } from '@infonews/sdk';

// 初始化 SDK
const client = new InfoNewsClient({
  apiKey: 'your-api-key'
});

// 获取新闻列表
try {
  const articles = await client.articles.getArticles();
  console.log(`获取到 ${articles.length} 篇文章`);
} catch (error) {
  console.error('错误:', error);
}
```

### .NET (C#)

```csharp
using InfoNews.SDK;

// 初始化 SDK
var client = new InfoNewsClient("your-api-key");

// 获取新闻列表
try
{
    var articles = await client.Articles.GetArticlesAsync();
    Console.WriteLine($"获取到 {articles.Count} 篇文章");
}
catch (Exception ex)
{
    Console.WriteLine($"错误: {ex.Message}");
}
```

## 🏗️ 项目结构

```
InfoNews-SDK/
├── 📁 swift/                  # iOS SDK (Swift)
│   ├── Sources/               # 源代码
│   ├── Tests/                 # 测试代码
│   ├── Package.swift          # Swift Package 配置
│   └── README.md              # iOS SDK 文档
├── 📁 kotlin/                 # Android SDK (Kotlin)
│   ├── src/                   # 源代码
│   ├── build.gradle.kts       # Gradle 配置
│   └── README.md              # Android SDK 文档
├── 📁 dart/                   # Flutter SDK (Dart)
│   ├── lib/                   # 源代码
│   ├── test/                  # 测试代码
│   ├── pubspec.yaml           # Dart 包配置
│   └── README.md              # Flutter SDK 文档
├── 📁 typescript/             # Web/Node.js SDK (TypeScript)
│   ├── src/                   # 源代码
│   ├── dist/                  # 构建输出
│   ├── package.json           # npm 包配置
│   └── README.md              # TypeScript SDK 文档
├── 📁 csharp/                 # .NET SDK (C#)
│   ├── src/                   # 源代码
│   ├── tests/                 # 测试代码
│   ├── InfoNews.SDK.csproj    # .NET 项目配置
│   └── README.md              # .NET SDK 文档
├── 📁 scripts/                # 构建和发布脚本
│   ├── gen-sdk.sh             # SDK 生成脚本
│   ├── build-all.sh           # 构建所有 SDK
│   └── publish-all.sh         # 发布所有 SDK
├── 📁 configs/                # 配置文件
│   ├── openapi.yml            # OpenAPI 规范
│   └── generator-configs/     # 生成器配置
├── 📁 docs/                   # 统一文档
│   ├── api-reference/         # API 参考
│   ├── examples/              # 示例代码
│   └── guides/                # 使用指南
├── 📁 examples/               # 示例项目
│   ├── ios-example/           # iOS 示例应用
│   ├── android-example/       # Android 示例应用
│   ├── flutter-example/       # Flutter 示例应用
│   ├── web-example/           # Web 示例应用
│   └── dotnet-example/        # .NET 示例应用
├── 📁 ci-cd/                  # CI/CD 配置
│   ├── github-actions/        # GitHub Actions
│   ├── docker/                # Docker 配置
│   └── scripts/               # 自动化脚本
└── 📄 Makefile                # 构建工具
```

## 🔧 开发指南

### 环境要求

- **Java 11+**: OpenAPI Generator 需要
- **Node.js 16+**: TypeScript SDK 开发
- **Swift 5.0+**: iOS SDK 开发
- **Kotlin 1.8+**: Android SDK 开发
- **Dart 3.0+**: Flutter SDK 开发
- **.NET 6.0+**: .NET SDK 开发

### 本地开发

```bash
# 克隆项目
git clone https://github.com/infonity-ai/InfoNews-SDK.git
cd InfoNews-SDK

# 安装依赖
make install

# 生成所有 SDK
make generate

# 构建所有 SDK
make build

# 运行测试
make test

# 发布到各平台
make publish
```

### 单独开发某个 SDK

```bash
# iOS SDK
cd swift
swift build
swift test

# Android SDK
cd kotlin
./gradlew build
./gradlew test

# Flutter SDK
cd dart
flutter pub get
flutter test

# TypeScript SDK
cd typescript
npm install
npm run build
npm test

# .NET SDK
cd csharp
dotnet build
dotnet test
```

## 📖 功能特性

### 🔐 认证
- API Key 认证
- JWT Token 支持
- 自动 Token 刷新

### 📄 分页
- 自动处理分页
- 游标分页支持
- 无限滚动适配

### 🔍 搜索
- 全文搜索
- 高级筛选
- 搜索建议

### 🌐 多语言
- 内容翻译
- 本地化支持
- 语言检测

### 📱 移动优化
- 离线缓存
- 弱网适配
- 电池优化

### 🚗 车机适配
- MQTT 推送
- 语音交互
- 驾驶安全

### 🛡️ 安全
- TLS 证书绑定
- 请求签名
- 安全存储

## 🧪 测试

### 单元测试
```bash
# 运行所有测试
make test

# 运行特定平台测试
make test-ios
make test-android
make test-flutter
make test-typescript
make test-dotnet
```

### 集成测试
```bash
# 运行集成测试
make test-integration

# 运行端到端测试
make test-e2e
```

### 性能测试
```bash
# 运行性能测试
make test-performance
```

## 🚀 发布流程

### 版本管理
- 使用语义化版本控制 (SemVer)
- 自动版本号生成
- 变更日志自动生成

### 发布到包管理器

#### iOS (Swift Package Manager)
```bash
# 发布到 GitHub
git tag v1.0.0
git push origin v1.0.0
```

#### Android (Maven Central)
```bash
# 发布到 Maven Central
./gradlew publishToMavenLocal
./gradlew publish
```

#### Flutter (pub.dev)
```bash
# 发布到 pub.dev
flutter pub publish
```

#### TypeScript (npm)
```bash
# 发布到 npm
npm publish
```

#### .NET (NuGet)
```bash
# 发布到 NuGet
dotnet pack
dotnet nuget push
```

## 📊 监控和统计

### 使用统计
- 下载量统计
- 使用情况分析
- 错误率监控

### 性能监控
- API 响应时间
- SDK 性能指标
- 崩溃率统计

## 🤝 贡献指南

### 开发流程
1. Fork 项目仓库
2. 创建功能分支
3. 编写代码和测试
4. 提交 Pull Request

### 代码规范
- 遵循各平台的最佳实践
- 编写完整的单元测试
- 更新相关文档
- 通过所有 CI 检查

### 发布流程
1. 更新版本号
2. 更新变更日志
3. 运行完整测试
4. 发布到各平台

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件。

## 🌟 更多资源

### 官方链接
- **项目主页**: https://sdk.infonews.com
- **在线文档**: https://docs.infonews.com/sdk
- **API 参考**: https://docs.infonews.com/sdk/api
- **示例项目**: https://github.com/infonity-ai/InfoNews-SDK-Examples

### 社区支持
- **GitHub 仓库**: https://github.com/infonity-ai/InfoNews-SDK
- **问题反馈**: https://github.com/infonity-ai/InfoNews-SDK/issues
- **功能建议**: https://github.com/infonity-ai/InfoNews-SDK/discussions
- **技术支持**: support@infonews.com

### 相关项目
- **InfoNews-API**: https://github.com/infonity-ai/InfoNews-API
- **InfoNews-Data**: https://github.com/infonity-ai/InfoNews-data
- **InfoNews-SaaS**: https://github.com/infonity-ai/InfoNews

---

**🎉 感谢使用 InfoNews-SDK！如有问题请随时联系我们。**