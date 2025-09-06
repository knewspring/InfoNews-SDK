# InfoNews-SDK 项目结构

本文档展示 InfoNews-SDK 项目的完整目录结构，包括多平台 SDK 的开发和发布流程。

## 📁 完整项目结构

```
InfoNews-SDK/
├── 📁 swift/                  # iOS SDK (Swift)
│   ├── 📁 Sources/            # 源代码
│   │   └── InfoNewsSDK/       # 主要 SDK 代码
│   │       ├── Models/        # 数据模型
│   │       ├── APIs/          # API 客户端
│   │       ├── Auth/          # 认证模块
│   │       └── Utils/         # 工具类
│   ├── 📁 Tests/              # 测试代码
│   │   └── InfoNewsSDKTests/  # 单元测试
│   ├── 📄 Package.swift       # Swift Package 配置
│   ├── 📄 README.md           # iOS SDK 文档
│   └── 📄 CHANGELOG.md        # 变更日志
├── 📁 kotlin/                 # Android SDK (Kotlin)
│   ├── 📁 src/                # 源代码
│   │   ├── main/kotlin/       # 主要代码
│   │   │   └── com/infonews/sdk/
│   │   │       ├── models/    # 数据模型
│   │   │       ├── apis/      # API 客户端
│   │   │       ├── auth/      # 认证模块
│   │   │       └── utils/     # 工具类
│   │   └── test/kotlin/       # 测试代码
│   ├── 📄 build.gradle.kts    # Gradle 配置
│   ├── 📄 README.md           # Android SDK 文档
│   └── 📄 CHANGELOG.md        # 变更日志
├── 📁 dart/                   # Flutter SDK (Dart)
│   ├── 📁 lib/                # 源代码
│   │   ├── src/               # 主要代码
│   │   │   ├── models/        # 数据模型
│   │   │   ├── apis/          # API 客户端
│   │   │   ├── auth/          # 认证模块
│   │   │   └── utils/         # 工具类
│   │   └── infonews_sdk.dart  # 主入口文件
│   ├── 📁 test/               # 测试代码
│   ├── 📄 pubspec.yaml        # Dart 包配置
│   ├── 📄 README.md           # Flutter SDK 文档
│   └── 📄 CHANGELOG.md        # 变更日志
├── 📁 typescript/             # Web/Node.js SDK (TypeScript)
│   ├── 📁 src/                # 源代码
│   │   ├── models/            # 数据模型
│   │   ├── apis/              # API 客户端
│   │   ├── auth/              # 认证模块
│   │   ├── utils/             # 工具类
│   │   └── index.ts           # 主入口文件
│   ├── 📁 dist/               # 构建输出
│   ├── 📁 test/               # 测试代码
│   ├── 📄 package.json        # npm 包配置
│   ├── 📄 tsconfig.json       # TypeScript 配置
│   ├── 📄 README.md           # TypeScript SDK 文档
│   └── 📄 CHANGELOG.md        # 变更日志
├── 📁 csharp/                 # .NET SDK (C#)
│   ├── 📁 src/                # 源代码
│   │   └── InfoNews.SDK/      # 主要 SDK 代码
│   │       ├── Models/        # 数据模型
│   │       ├── APIs/          # API 客户端
│   │       ├── Auth/          # 认证模块
│   │       └── Utils/         # 工具类
│   ├── 📁 tests/              # 测试代码
│   │   └── InfoNews.SDK.Tests/
│   ├── 📄 InfoNews.SDK.csproj # .NET 项目配置
│   ├── 📄 README.md           # .NET SDK 文档
│   └── 📄 CHANGELOG.md        # 变更日志
├── 📁 scripts/                # 构建和发布脚本
│   ├── gen-sdk.sh             # SDK 生成脚本
│   ├── build-all.sh           # 构建所有 SDK
│   ├── test-all.sh            # 测试所有 SDK
│   ├── publish-all.sh         # 发布所有 SDK
│   └── version-bump.sh        # 版本号更新脚本
├── 📁 configs/                # 配置文件
│   ├── openapi.yml            # OpenAPI 规范
│   └── generator-configs/     # 生成器配置
│       ├── swift-config.json  # Swift 生成器配置
│       ├── kotlin-config.json # Kotlin 生成器配置
│       ├── dart-config.json   # Dart 生成器配置
│       ├── typescript-config.json # TypeScript 生成器配置
│       └── csharp-config.json # C# 生成器配置
├── 📁 docs/                   # 统一文档
│   ├── api-reference/         # API 参考
│   │   ├── swift/             # iOS API 参考
│   │   ├── kotlin/            # Android API 参考
│   │   ├── dart/              # Flutter API 参考
│   │   ├── typescript/        # TypeScript API 参考
│   │   └── csharp/            # .NET API 参考
│   ├── examples/              # 示例代码
│   │   ├── basic-usage/       # 基础使用示例
│   │   ├── advanced-usage/    # 高级使用示例
│   │   └── best-practices/    # 最佳实践
│   ├── guides/                # 使用指南
│   │   ├── getting-started.md # 快速开始
│   │   ├── authentication.md  # 认证指南
│   │   ├── error-handling.md  # 错误处理
│   │   └── migration.md       # 迁移指南
│   └── README.md              # 文档首页
├── 📁 examples/               # 示例项目
│   ├── ios-example/           # iOS 示例应用
│   │   ├── InfoNewsExample/   # 示例应用代码
│   │   ├── InfoNewsExample.xcodeproj # Xcode 项目
│   │   └── README.md          # 示例说明
│   ├── android-example/       # Android 示例应用
│   │   ├── app/               # 应用代码
│   │   ├── build.gradle       # 构建配置
│   │   └── README.md          # 示例说明
│   ├── flutter-example/       # Flutter 示例应用
│   │   ├── lib/               # 应用代码
│   │   ├── pubspec.yaml       # 依赖配置
│   │   └── README.md          # 示例说明
│   ├── web-example/           # Web 示例应用
│   │   ├── src/               # 应用代码
│   │   ├── package.json       # 依赖配置
│   │   └── README.md          # 示例说明
│   └── dotnet-example/        # .NET 示例应用
│       ├── Program.cs         # 应用代码
│       ├── InfoNewsExample.csproj # 项目配置
│       └── README.md          # 示例说明
├── 📁 ci-cd/                  # CI/CD 配置
│   ├── github-actions/        # GitHub Actions
│   │   ├── ci.yml             # 持续集成
│   │   ├── release.yml        # 发布流程
│   │   └── security.yml       # 安全扫描
│   ├── docker/                # Docker 配置
│   │   ├── Dockerfile         # 构建镜像
│   │   └── docker-compose.yml # 服务编排
│   └── scripts/               # 自动化脚本
│       ├── deploy.sh          # 部署脚本
│       └── rollback.sh        # 回滚脚本
├── 📄 Makefile                # 构建工具
├── 📄 README.md               # 项目说明
├── 📄 LICENSE                 # 许可证
├── 📄 CHANGELOG.md            # 项目变更日志
├── 📄 CONTRIBUTING.md         # 贡献指南
└── 📄 openapi-generator-cli-7.2.0.jar # OpenAPI 生成器
```

## 🏗️ SDK 架构设计

### 统一 API 接口
所有平台的 SDK 都遵循相同的 API 设计模式：

```typescript
// 统一的 API 接口设计
interface InfoNewsClient {
  // 认证
  auth: AuthManager;
  
  // 文章管理
  articles: ArticlesAPI;
  
  // 频道管理
  channels: ChannelsAPI;
  
  // 用户管理
  users: UsersAPI;
  
  // 搜索功能
  search: SearchAPI;
  
  // 翻译功能
  translation: TranslationAPI;
}
```

### 数据模型统一
所有平台使用相同的数据模型结构：

```typescript
// 文章模型
interface Article {
  id: string;
  title: string;
  content: string;
  url: string;
  author: string;
  category: string;
  language: string;
  publishedAt: Date;
  imageUrl?: string;
  tags: string[];
}
```

### 错误处理统一
所有平台使用统一的错误处理机制：

```typescript
// 错误类型
enum ErrorType {
  NETWORK_ERROR = 'NETWORK_ERROR',
  AUTHENTICATION_ERROR = 'AUTHENTICATION_ERROR',
  VALIDATION_ERROR = 'VALIDATION_ERROR',
  SERVER_ERROR = 'SERVER_ERROR'
}

// 错误信息
interface SDKError {
  type: ErrorType;
  message: string;
  code?: number;
  details?: any;
}
```

## 🔧 开发工作流

### 1. 代码生成
```bash
# 从 OpenAPI 规范生成所有 SDK
make generate

# 生成特定平台 SDK
make generate-swift
make generate-kotlin
make generate-dart
make generate-typescript
make generate-dotnet
```

### 2. 本地开发
```bash
# 安装所有依赖
make install

# 构建所有 SDK
make build

# 运行所有测试
make test

# 验证所有 SDK
make validate
```

### 3. 文档生成
```bash
# 生成所有文档
make docs

# 生成特定平台文档
make docs-swift
make docs-kotlin
make docs-dart
make docs-typescript
make docs-dotnet
```

### 4. 示例构建
```bash
# 构建所有示例
make examples

# 构建特定平台示例
make example-swift
make example-kotlin
make example-dart
make example-typescript
make example-dotnet
```

## 📦 发布流程

### 版本管理
- 使用语义化版本控制 (SemVer)
- 主版本号：不兼容的 API 修改
- 次版本号：向下兼容的功能性新增
- 修订号：向下兼容的问题修正

### 发布步骤
1. **更新版本号**
   ```bash
   make version-bump patch  # 修订号 +1
   make version-bump minor  # 次版本号 +1
   make version-bump major  # 主版本号 +1
   ```

2. **生成变更日志**
   ```bash
   make changelog
   ```

3. **运行完整测试**
   ```bash
   make test
   make test-integration
   ```

4. **发布到各平台**
   ```bash
   make publish
   ```

### 包管理器发布

#### iOS (Swift Package Manager)
- 发布到 GitHub Releases
- 自动创建 Git Tag
- 支持 Swift Package Manager 依赖

#### Android (Maven Central)
- 发布到 Maven Central
- 支持 Gradle 依赖
- 自动签名和验证

#### Flutter (pub.dev)
- 发布到 pub.dev
- 支持 Flutter 依赖
- 自动文档生成

#### TypeScript (npm)
- 发布到 npm registry
- 支持 npm/yarn 依赖
- 自动类型定义生成

#### .NET (NuGet)
- 发布到 NuGet Gallery
- 支持 .NET 依赖
- 自动包验证

## 🧪 测试策略

### 单元测试
- 每个平台都有完整的单元测试
- 测试覆盖率要求 > 80%
- 使用各平台的标准测试框架

### 集成测试
- 测试与 InfoNews-API 的集成
- 模拟真实 API 调用
- 测试错误处理和重试机制

### 端到端测试
- 测试完整的用户场景
- 跨平台功能一致性测试
- 性能基准测试

### 兼容性测试
- 测试不同版本的操作系统
- 测试不同版本的开发工具
- 向后兼容性测试

## 📊 监控和统计

### 使用统计
- 下载量统计
- 使用情况分析
- 错误率监控

### 性能监控
- API 响应时间
- SDK 性能指标
- 内存使用情况

### 质量指标
- 代码覆盖率
- 代码质量评分
- 安全漏洞扫描

## 🔐 安全考虑

### 代码安全
- 依赖漏洞扫描
- 代码安全审计
- 敏感信息检查

### 发布安全
- 包签名验证
- 完整性检查
- 来源验证

### 运行时安全
- API 密钥保护
- 数据传输加密
- 本地存储安全

## 📝 维护指南

### 定期维护
- 依赖更新
- 安全补丁
- 性能优化

### 版本支持
- 长期支持版本 (LTS)
- 定期安全更新
- 迁移指南提供

### 社区支持
- 问题反馈处理
- 功能建议收集
- 文档持续改进

---

**最后更新**: 2024-12-19
**维护者**: InfoNews SDK 团队




