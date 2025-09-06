#!/bin/bash

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 日志函数
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# 检查必要文件
check_dependencies() {
    log_info "检查依赖..."
    
    if [ ! -f "docs/api/openapi.yml" ]; then
        log_error "OpenAPI 规范文件不存在: docs/api/openapi.yml"
        exit 1
    fi
    
    if ! command -v docker &> /dev/null; then
        log_error "Docker 未安装或不可用"
        exit 1
    fi
    
    log_success "依赖检查通过"
}

# 生成 SDK
generate_sdk() {
    local language=$1
    local output_dir=$2
    local package_name=$3
    local additional_props=$4
    
    log_info "生成 ${language} SDK..."
    
    # 创建输出目录
    mkdir -p "sdks/${output_dir}"
    
    # 使用 Docker 运行 OpenAPI Generator
    docker run --rm \
        -v "${PWD}:/local" \
        openapitools/openapi-generator-cli:v7.2.0 generate \
        -i /local/docs/api/openapi.yml \
        -g "${language}" \
        -o "/local/sdks/${output_dir}" \
        --package-name "${package_name}" \
        ${additional_props}
    
    if [ $? -eq 0 ]; then
        log_success "${language} SDK 生成完成: sdks/${output_dir}"
    else
        log_error "${language} SDK 生成失败"
        return 1
    fi
}

# 主函数
main() {
    echo
    echo "=== 生成 InfoNews SDK ==="
    log_info "开始生成 InfoNews SDK..."
    
    check_dependencies
    
    # 清理旧的 SDK
    log_info "清理旧的 SDK..."
    rm -rf sdks/
    mkdir -p sdks/
    
    # 生成各种语言的 SDK
    log_info "开始生成多语言 SDK..."
    
    # Swift SDK (iOS)
    generate_sdk "swift5" "swift" "InfoNewsSDK" \
        "--additional-properties=projectName=InfoNewsSDK,classPrefix=IN,responseAs=AsyncAwait"
    
    # Kotlin SDK (Android)
    generate_sdk "kotlin" "kotlin" "com.infonews.sdk" \
        "--additional-properties=packageName=com.infonews.sdk,groupId=com.infonews,artifactId=infonews-sdk"
    
    # Dart SDK (Flutter)
    generate_sdk "dart" "dart" "infonews_sdk" \
        "--additional-properties=packageName=infonews_sdk,pubName=infonews_sdk"
    
    # TypeScript SDK (Web/Node.js)
    generate_sdk "typescript-axios" "typescript" "infonews-sdk" \
        "--additional-properties=npmName=infonews-sdk,npmVersion=1.0.0,withInterfaces=true"
    
    # C# SDK (.NET)
    generate_sdk "csharp" "csharp" "InfoNews.SDK" \
        "--additional-properties=packageName=InfoNews.SDK,clientPackage=InfoNews.SDK.Client"
    
    log_success "所有 SDK 生成完成！"
    
    # 创建 README
    log_info "生成 SDK 总览文档..."
    cat > sdks/README.md << 'EOF'
# InfoNews SDK

InfoNews 多语言客户端 SDK，支持以下平台：

## 支持的平台

| 平台 | 语言 | 目录 | 安装方式 |
|------|------|------|----------|
| iOS | Swift | `swift/` | Swift Package Manager |
| Android | Kotlin | `kotlin/` | Gradle |
| Flutter | Dart | `dart/` | pub.dev |
| Web/Node.js | TypeScript | `typescript/` | npm |
| .NET | C# | `csharp/` | NuGet |

## 快速开始

### iOS (Swift)
```swift
import InfoNewsSDK

let client = DefaultAPI()
let articles = try await client.getArticles()
```

### Android (Kotlin)
```kotlin
import com.infonews.sdk.DefaultApi

val client = DefaultApi()
val articles = client.getArticles()
```

### Flutter (Dart)
```dart
import 'package:infonews_sdk/api.dart';

final client = DefaultApi();
final articles = await client.getArticles();
```

### Web/Node.js (TypeScript)
```typescript
import { DefaultApi } from 'infonews-sdk';

const client = new DefaultApi();
const articles = await client.getArticles();
```

### .NET (C#)
```csharp
using InfoNews.SDK.Client;

var client = new DefaultApi();
var articles = await client.GetArticlesAsync();
```

## 配置

所有 SDK 都支持以下配置：

- **Base URL**: API 服务器地址
- **API Key**: 认证密钥
- **Timeout**: 请求超时时间
- **Retry**: 重试策略

详细文档请参考各平台的具体说明。
EOF
    
    log_success "SDK 总览文档生成完成: sdks/README.md"
    
    echo
    log_success "🎉 所有任务完成！"
    echo
    echo "生成的 SDK 位于以下目录："
    echo "  - iOS (Swift): sdks/swift/"
    echo "  - Android (Kotlin): sdks/kotlin/"
    echo "  - Flutter (Dart): sdks/dart/"
    echo "  - Web/Node.js (TypeScript): sdks/typescript/"
    echo "  - .NET (C#): sdks/csharp/"
    echo
    echo "下一步："
    echo "  1. 测试各 SDK 的基本功能"
    echo "  2. 完善文档站的 SDK 使用指南"
    echo "  3. 发布到各平台的包管理器"
}

# 执行主函数
main "$@"
