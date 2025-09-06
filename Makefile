# InfoNews-SDK Makefile

.PHONY: help install generate build test publish clean

# 默认目标
.DEFAULT_GOAL := help

# 变量
SDK_DIRS := swift kotlin dart typescript csharp
OPENAPI_GENERATOR := java -jar openapi-generator-cli-7.2.0.jar
OPENAPI_SPEC := configs/openapi.yml

# 帮助信息
help: ## 显示帮助信息
	@echo "InfoNews-SDK 构建和发布工具"
	@echo ""
	@echo "可用命令:"
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

# 安装依赖
install: ## 安装所有依赖
	@echo "Installing dependencies for all SDKs..."
	@for sdk in $(SDK_DIRS); do \
		echo "Installing dependencies for $$sdk..."; \
		$(MAKE) install-$$sdk; \
	done
	@echo "All dependencies installed!"

install-swift: ## 安装 iOS SDK 依赖
	@echo "Installing Swift dependencies..."
	@cd swift && swift package resolve

install-kotlin: ## 安装 Android SDK 依赖
	@echo "Installing Kotlin dependencies..."
	@cd kotlin && ./gradlew dependencies

install-dart: ## 安装 Flutter SDK 依赖
	@echo "Installing Dart dependencies..."
	@cd dart && flutter pub get

install-typescript: ## 安装 TypeScript SDK 依赖
	@echo "Installing TypeScript dependencies..."
	@cd typescript && npm install

install-dotnet: ## 安装 .NET SDK 依赖
	@echo "Installing .NET dependencies..."
	@cd csharp && dotnet restore

# 生成 SDK
generate: ## 生成所有 SDK
	@echo "Generating all SDKs from OpenAPI spec..."
	@if [ ! -f $(OPENAPI_SPEC) ]; then \
		echo "Error: OpenAPI spec not found at $(OPENAPI_SPEC)"; \
		echo "Please copy the OpenAPI spec from InfoNews-API project"; \
		exit 1; \
	fi
	@for sdk in $(SDK_DIRS); do \
		echo "Generating $$sdk SDK..."; \
		$(MAKE) generate-$$sdk; \
	done
	@echo "All SDKs generated!"

generate-swift: ## 生成 iOS SDK
	@echo "Generating Swift SDK..."
	$(OPENAPI_GENERATOR) generate \
		-i $(OPENAPI_SPEC) \
		-g swift5 \
		-o swift \
		--additional-properties=projectName=InfoNewsSDK,responseAs=AsyncAwait

generate-kotlin: ## 生成 Android SDK
	@echo "Generating Kotlin SDK..."
	$(OPENAPI_GENERATOR) generate \
		-i $(OPENAPI_SPEC) \
		-g kotlin \
		-o kotlin \
		--additional-properties=packageName=com.infonews.sdk,library=retrofit2

generate-dart: ## 生成 Flutter SDK
	@echo "Generating Dart SDK..."
	$(OPENAPI_GENERATOR) generate \
		-i $(OPENAPI_SPEC) \
		-g dart \
		-o dart \
		--additional-properties=pubName=infonews_sdk,pubVersion=1.0.0

generate-typescript: ## 生成 TypeScript SDK
	@echo "Generating TypeScript SDK..."
	$(OPENAPI_GENERATOR) generate \
		-i $(OPENAPI_SPEC) \
		-g typescript-axios \
		-o typescript \
		--additional-properties=npmName=@infonews/sdk,npmVersion=1.0.0

generate-dotnet: ## 生成 .NET SDK
	@echo "Generating .NET SDK..."
	$(OPENAPI_GENERATOR) generate \
		-i $(OPENAPI_SPEC) \
		-g csharp \
		-o csharp \
		--additional-properties=packageName=InfoNews.SDK,packageVersion=1.0.0

# 构建 SDK
build: ## 构建所有 SDK
	@echo "Building all SDKs..."
	@for sdk in $(SDK_DIRS); do \
		echo "Building $$sdk SDK..."; \
		$(MAKE) build-$$sdk; \
	done
	@echo "All SDKs built!"

build-swift: ## 构建 iOS SDK
	@echo "Building Swift SDK..."
	@cd swift && swift build

build-kotlin: ## 构建 Android SDK
	@echo "Building Kotlin SDK..."
	@cd kotlin && ./gradlew build

build-dart: ## 构建 Flutter SDK
	@echo "Building Dart SDK..."
	@cd dart && flutter pub get && flutter analyze

build-typescript: ## 构建 TypeScript SDK
	@echo "Building TypeScript SDK..."
	@cd typescript && npm run build

build-dotnet: ## 构建 .NET SDK
	@echo "Building .NET SDK..."
	@cd csharp && dotnet build

# 测试
test: ## 运行所有测试
	@echo "Running tests for all SDKs..."
	@for sdk in $(SDK_DIRS); do \
		echo "Testing $$sdk SDK..."; \
		$(MAKE) test-$$sdk; \
	done
	@echo "All tests completed!"

test-swift: ## 测试 iOS SDK
	@echo "Testing Swift SDK..."
	@cd swift && swift test

test-kotlin: ## 测试 Android SDK
	@echo "Testing Kotlin SDK..."
	@cd kotlin && ./gradlew test

test-dart: ## 测试 Flutter SDK
	@echo "Testing Dart SDK..."
	@cd dart && flutter test

test-typescript: ## 测试 TypeScript SDK
	@echo "Testing TypeScript SDK..."
	@cd typescript && npm test

test-dotnet: ## 测试 .NET SDK
	@echo "Testing .NET SDK..."
	@cd csharp && dotnet test

# 发布
publish: ## 发布所有 SDK
	@echo "Publishing all SDKs..."
	@for sdk in $(SDK_DIRS); do \
		echo "Publishing $$sdk SDK..."; \
		$(MAKE) publish-$$sdk; \
	done
	@echo "All SDKs published!"

publish-swift: ## 发布 iOS SDK
	@echo "Publishing Swift SDK..."
	@cd swift && \
	git add . && \
	git commit -m "Release Swift SDK v1.0.0" && \
	git tag v1.0.0 && \
	git push origin main && \
	git push origin v1.0.0

publish-kotlin: ## 发布 Android SDK
	@echo "Publishing Kotlin SDK..."
	@cd kotlin && ./gradlew publishToMavenLocal

publish-dart: ## 发布 Flutter SDK
	@echo "Publishing Dart SDK..."
	@cd dart && flutter pub publish --dry-run

publish-typescript: ## 发布 TypeScript SDK
	@echo "Publishing TypeScript SDK..."
	@cd typescript && npm publish --dry-run

publish-dotnet: ## 发布 .NET SDK
	@echo "Publishing .NET SDK..."
	@cd csharp && dotnet pack && dotnet nuget push --dry-run

# 清理
clean: ## 清理所有构建文件
	@echo "Cleaning all SDKs..."
	@for sdk in $(SDK_DIRS); do \
		echo "Cleaning $$sdk SDK..."; \
		$(MAKE) clean-$$sdk; \
	done
	@echo "All SDKs cleaned!"

clean-swift: ## 清理 iOS SDK
	@echo "Cleaning Swift SDK..."
	@cd swift && swift package clean

clean-kotlin: ## 清理 Android SDK
	@echo "Cleaning Kotlin SDK..."
	@cd kotlin && ./gradlew clean

clean-dart: ## 清理 Flutter SDK
	@echo "Cleaning Dart SDK..."
	@cd dart && flutter clean

clean-typescript: ## 清理 TypeScript SDK
	@echo "Cleaning TypeScript SDK..."
	@cd typescript && rm -rf dist node_modules

clean-dotnet: ## 清理 .NET SDK
	@echo "Cleaning .NET SDK..."
	@cd csharp && dotnet clean

# 验证
validate: ## 验证所有 SDK
	@echo "Validating all SDKs..."
	@for sdk in $(SDK_DIRS); do \
		echo "Validating $$sdk SDK..."; \
		$(MAKE) validate-$$sdk; \
	done
	@echo "All SDKs validated!"

validate-swift: ## 验证 iOS SDK
	@echo "Validating Swift SDK..."
	@cd swift && swift package resolve && swift build

validate-kotlin: ## 验证 Android SDK
	@echo "Validating Kotlin SDK..."
	@cd kotlin && ./gradlew build

validate-dart: ## 验证 Flutter SDK
	@echo "Validating Dart SDK..."
	@cd dart && flutter pub get && flutter analyze

validate-typescript: ## 验证 TypeScript SDK
	@echo "Validating TypeScript SDK..."
	@cd typescript && npm install && npm run build

validate-dotnet: ## 验证 .NET SDK
	@echo "Validating .NET SDK..."
	@cd csharp && dotnet restore && dotnet build

# 文档
docs: ## 生成所有文档
	@echo "Generating documentation for all SDKs..."
	@for sdk in $(SDK_DIRS); do \
		echo "Generating docs for $$sdk SDK..."; \
		$(MAKE) docs-$$sdk; \
	done
	@echo "All documentation generated!"

docs-site: ## 构建文档网站
	@echo "Building documentation site..."
	@cd docs && npm install
	@cd docs && npm run build
	@echo "Documentation site built!"

docs-serve: ## 启动文档网站开发服务器
	@echo "Starting documentation development server..."
	@cd docs && npm install
	@cd docs && npm start

docs-deploy: ## 部署文档网站
	@echo "Deploying documentation site..."
	@cd docs && npm run deploy

docs-swift: ## 生成 iOS SDK 文档
	@echo "Generating Swift SDK documentation..."
	@cd swift && swift package generate-documentation

docs-kotlin: ## 生成 Android SDK 文档
	@echo "Generating Kotlin SDK documentation..."
	@cd kotlin && ./gradlew dokkaHtml

docs-dart: ## 生成 Flutter SDK 文档
	@echo "Generating Dart SDK documentation..."
	@cd dart && dart doc

docs-typescript: ## 生成 TypeScript SDK 文档
	@echo "Generating TypeScript SDK documentation..."
	@cd typescript && npm run docs

docs-dotnet: ## 生成 .NET SDK 文档
	@echo "Generating .NET SDK documentation..."
	@cd csharp && dotnet build && dotnet doc

# 示例
examples: ## 构建所有示例项目
	@echo "Building all example projects..."
	@for sdk in $(SDK_DIRS); do \
		echo "Building $$sdk example..."; \
		$(MAKE) example-$$sdk; \
	done
	@echo "All examples built!"

example-swift: ## 构建 iOS 示例
	@echo "Building Swift example..."
	@cd examples/ios-example && xcodebuild -scheme InfoNewsExample build

example-kotlin: ## 构建 Android 示例
	@echo "Building Kotlin example..."
	@cd examples/android-example && ./gradlew build

example-dart: ## 构建 Flutter 示例
	@echo "Building Dart example..."
	@cd examples/flutter-example && flutter build apk

example-typescript: ## 构建 Web 示例
	@echo "Building TypeScript example..."
	@cd examples/web-example && npm run build

example-dotnet: ## 构建 .NET 示例
	@echo "Building .NET example..."
	@cd examples/dotnet-example && dotnet build

# 版本管理
version: ## 显示版本信息
	@echo "InfoNews-SDK version information:"
	@echo "OpenAPI Generator: $(shell java -jar openapi-generator-cli-7.2.0.jar version)"
	@echo "Git commit: $(shell git rev-parse --short HEAD 2>/dev/null || echo 'unknown')"
	@echo "Build time: $(shell date -u +%Y-%m-%dT%H:%M:%SZ)"

# 检查环境
check-env: ## 检查开发环境
	@echo "Checking development environment..."
	@echo "Java version: $(shell java -version 2>&1 | head -n 1)"
	@echo "Node.js version: $(shell node --version 2>/dev/null || echo 'not installed')"
	@echo "Swift version: $(shell swift --version 2>/dev/null | head -n 1 || echo 'not installed')"
	@echo "Kotlin version: $(shell kotlin -version 2>/dev/null || echo 'not installed')"
	@echo "Dart version: $(shell dart --version 2>/dev/null | head -n 1 || echo 'not installed')"
	@echo ".NET version: $(shell dotnet --version 2>/dev/null || echo 'not installed')"
