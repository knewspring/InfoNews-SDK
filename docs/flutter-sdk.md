---
sidebar_position: 4
---

# Flutter SDK

基于 Dart 和 Dio 的 InfoNews API 客户端 SDK，支持 iOS、Android 和 Web 平台。

## 安装

### pubspec.yaml

在你的 `pubspec.yaml` 文件中添加依赖：

```yaml
dependencies:
  infonews_sdk: ^1.0.0
  dio: ^5.0.0
```

然后运行：

```bash
flutter pub get
```

## 基本用法

### 初始化客户端

```dart
import 'package:infonews_sdk/api.dart';

// 配置 API 客户端
final apiClient = ApiClient(
  basePath: 'https://api.infonews.com',
  dio: Dio()..options.headers['X-API-Key'] = 'your-api-key-here',
);

// 创建 API 实例
final newsApi = DefaultApi(apiClient);
```

### 获取新闻文章

```dart
Future<void> fetchNews() async {
  try {
    final response = await newsApi.apiV1ArticlesGet(
      page: 1,
      limit: 20,
      category: 'technology',
    );
    
    if (response.data?.success == true) {
      final articles = response.data?.data ?? [];
      
      for (final article in articles) {
        print('标题: ${article.title}');
        print('分类: ${article.category}');
      }
    }
  } catch (e) {
    print('获取文章失败: $e');
  }
}
```

### 搜索文章

```dart
Future<List<Article>> searchNews(String query) async {
  try {
    final response = await newsApi.apiV1ArticlesSearchGet(
      query: query,
      language: 'zh-CN',
      page: 1,
      limit: 10,
    );
    
    return response.data?.data ?? [];
  } catch (e) {
    print('搜索失败: $e');
    return [];
  }
}
```

## 状态管理

### 使用 Provider

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NewsProvider extends ChangeNotifier {
  final DefaultApi _newsApi;
  
  List<Article> _articles = [];
  bool _isLoading = false;
  String? _error;
  
  List<Article> get articles => _articles;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  NewsProvider(this._newsApi);
  
  Future<void> loadNews({String? category}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final response = await _newsApi.apiV1ArticlesGet(
        category: category,
        page: 1,
        limit: 20,
      );
      
      _articles = response.data?.data ?? [];
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

// 在 Widget 中使用
class NewsListWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<NewsProvider>(
      builder: (context, newsProvider, child) {
        if (newsProvider.isLoading) {
          return CircularProgressIndicator();
        }
        
        if (newsProvider.error != null) {
          return Text('错误: ${newsProvider.error}');
        }
        
        return ListView.builder(
          itemCount: newsProvider.articles.length,
          itemBuilder: (context, index) {
            final article = newsProvider.articles[index];
            return ListTile(
              title: Text(article.title ?? ''),
              subtitle: Text(article.summary ?? ''),
            );
          },
        );
      },
    );
  }
}
```

### 使用 BLoC

```dart
import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class NewsEvent {}

class LoadNews extends NewsEvent {
  final String? category;
  LoadNews({this.category});
}

class SearchNews extends NewsEvent {
  final String query;
  SearchNews(this.query);
}

// States
abstract class NewsState {}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final List<Article> articles;
  NewsLoaded(this.articles);
}

class NewsError extends NewsState {
  final String message;
  NewsError(this.message);
}

// BLoC
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final DefaultApi newsApi;
  
  NewsBloc(this.newsApi) : super(NewsInitial()) {
    on<LoadNews>(_onLoadNews);
    on<SearchNews>(_onSearchNews);
  }
  
  Future<void> _onLoadNews(LoadNews event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    
    try {
      final response = await newsApi.apiV1ArticlesGet(
        category: event.category,
        page: 1,
        limit: 20,
      );
      
      emit(NewsLoaded(response.data?.data ?? []));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
  
  Future<void> _onSearchNews(SearchNews event, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    
    try {
      final response = await newsApi.apiV1ArticlesSearchGet(
        query: event.query,
        page: 1,
        limit: 20,
      );
      
      emit(NewsLoaded(response.data?.data ?? []));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}
```

## 错误处理

```dart
import 'package:dio/dio.dart';

Future<List<Article>> safeApiCall() async {
  try {
    final response = await newsApi.apiV1ArticlesGet();
    return response.data?.data ?? [];
  } on DioException catch (e) {
    switch (e.response?.statusCode) {
      case 401:
        throw Exception('认证失败，请检查 API Key');
      case 404:
        throw Exception('资源未找到');
      case 429:
        throw Exception('请求过于频繁，请稍后重试');
      case 500:
        throw Exception('服务器内部错误');
      default:
        throw Exception('网络错误: ${e.message}');
    }
  } catch (e) {
    throw Exception('未知错误: $e');
  }
}
```

## 移动端优化

### 离线缓存

```dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class NewsCache {
  static Database? _database;
  
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }
  
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'news_cache.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE cached_articles(
            id TEXT PRIMARY KEY,
            title TEXT,
            content TEXT,
            category TEXT,
            published_at TEXT,
            cached_at INTEGER
          )
        ''');
      },
    );
  }
  
  Future<void> cacheArticles(List<Article> articles) async {
    final db = await database;
    final batch = db.batch();
    
    for (final article in articles) {
      batch.insert(
        'cached_articles',
        {
          'id': article.id,
          'title': article.title,
          'content': article.content,
          'category': article.category,
          'published_at': article.publishedAt?.toIso8601String(),
          'cached_at': DateTime.now().millisecondsSinceEpoch,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    
    await batch.commit();
  }
  
  Future<List<Article>> getCachedArticles() async {
    final db = await database;
    final maps = await db.query('cached_articles');
    
    return maps.map((map) => Article(
      id: map['id'] as String,
      title: map['title'] as String,
      content: map['content'] as String,
      category: map['category'] as String,
      publishedAt: DateTime.parse(map['published_at'] as String),
    )).toList();
  }
}
```

### 网络状态处理

```dart
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkAwareNewsRepository {
  final DefaultApi newsApi;
  final NewsCache cache;
  
  NetworkAwareNewsRepository(this.newsApi, this.cache);
  
  Future<List<Article>> getNews({String? category}) async {
    final connectivityResult = await Connectivity().checkConnectivity();
    final hasNetwork = connectivityResult != ConnectivityResult.none;
    
    if (hasNetwork) {
      try {
        final response = await newsApi.apiV1ArticlesGet(category: category);
        final articles = response.data?.data ?? [];
        
        // 缓存到本地
        await cache.cacheArticles(articles);
        return articles;
      } catch (e) {
        print('网络请求失败，使用缓存数据: $e');
        return await cache.getCachedArticles();
      }
    } else {
      return await cache.getCachedArticles();
    }
  }
}
```

### 图片缓存和优化

```dart
import 'package:cached_network_image/cached_network_image.dart';

class NewsImageWidget extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  
  const NewsImageWidget({
    Key? key,
    this.imageUrl,
    this.width,
    this.height,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        child: Icon(Icons.image_not_supported),
      );
    }
    
    return CachedNetworkImage(
      imageUrl: imageUrl!,
      width: width,
      height: height,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        width: width,
        height: height,
        child: CircularProgressIndicator(),
      ),
      errorWidget: (context, url, error) => Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        child: Icon(Icons.error),
      ),
    );
  }
}
```

## 安全特性

### 证书绑定

```dart
import 'package:dio_certificate_pinning/dio_certificate_pinning.dart';

Dio createSecureDio() {
  final dio = Dio();
  
  dio.interceptors.add(
    CertificatePinningInterceptor(
      allowedSHAFingerprints: [
        'AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA:AA'
      ],
    ),
  );
  
  return dio;
}
```

### 安全存储

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureApiKeyStorage {
  static const _storage = FlutterSecureStorage();
  static const _keyApiKey = 'infonews_api_key';
  
  static Future<void> saveApiKey(String apiKey) async {
    await _storage.write(key: _keyApiKey, value: apiKey);
  }
  
  static Future<String?> getApiKey() async {
    return await _storage.read(key: _keyApiKey);
  }
  
  static Future<void> clearApiKey() async {
    await _storage.delete(key: _keyApiKey);
  }
}
```

## 性能优化

### 请求去重

```dart
class RequestDeduplicator {
  final Map<String, Future> _pendingRequests = {};
  
  Future<T> deduplicate<T>(String key, Future<T> Function() request) async {
    if (_pendingRequests.containsKey(key)) {
      return await _pendingRequests[key] as T;
    }
    
    final future = request();
    _pendingRequests[key] = future;
    
    try {
      final result = await future;
      return result;
    } finally {
      _pendingRequests.remove(key);
    }
  }
}

// 使用示例
final deduplicator = RequestDeduplicator();

Future<List<Article>> getNewsWithDeduplication(String category) {
  return deduplicator.deduplicate(
    'news_$category',
    () async {
      final response = await newsApi.apiV1ArticlesGet(category: category);
      return response.data?.data ?? [];
    },
  );
}
```

### 分页加载

```dart
class PaginatedNewsLoader {
  final DefaultApi newsApi;
  final List<Article> _articles = [];
  int _currentPage = 1;
  bool _hasMoreData = true;
  bool _isLoading = false;
  
  PaginatedNewsLoader(this.newsApi);
  
  List<Article> get articles => List.unmodifiable(_articles);
  bool get hasMoreData => _hasMoreData;
  bool get isLoading => _isLoading;
  
  Future<void> loadNextPage({String? category}) async {
    if (_isLoading || !_hasMoreData) return;
    
    _isLoading = true;
    
    try {
      final response = await newsApi.apiV1ArticlesGet(
        page: _currentPage,
        limit: 20,
        category: category,
      );
      
      final newArticles = response.data?.data ?? [];
      
      if (newArticles.isEmpty) {
        _hasMoreData = false;
      } else {
        _articles.addAll(newArticles);
        _currentPage++;
      }
    } catch (e) {
      print('加载下一页失败: $e');
    } finally {
      _isLoading = false;
    }
  }
  
  void reset() {
    _articles.clear();
    _currentPage = 1;
    _hasMoreData = true;
    _isLoading = false;
  }
}
```

## 实时更新

### WebSocket 连接

```dart
import 'package:web_socket_channel/web_socket_channel.dart';

class NewsWebSocketService {
  WebSocketChannel? _channel;
  StreamController<Article>? _controller;
  
  Stream<Article> get newsStream => _controller?.stream ?? Stream.empty();
  
  void connect() {
    _controller = StreamController<Article>.broadcast();
    
    _channel = WebSocketChannel.connect(
      Uri.parse('wss://api.infonews.com/ws'),
    );
    
    _channel!.stream.listen(
      (data) {
        try {
          final json = jsonDecode(data);
          final article = Article.fromJson(json);
          _controller?.add(article);
        } catch (e) {
          print('解析 WebSocket 数据失败: $e');
        }
      },
      onError: (error) {
        print('WebSocket 错误: $error');
        _reconnect();
      },
      onDone: () {
        print('WebSocket 连接关闭');
        _reconnect();
      },
    );
  }
  
  void _reconnect() {
    Future.delayed(Duration(seconds: 5), () {
      connect();
    });
  }
  
  void disconnect() {
    _channel?.sink.close();
    _controller?.close();
  }
}
```

### 推送通知

```dart
import 'package:firebase_messaging/firebase_messaging.dart';

class NewsPushNotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  
  Future<void> initialize() async {
    // 请求通知权限
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    
    // 获取 FCM token
    final token = await _messaging.getToken();
    print('FCM Token: $token');
    
    // 监听前台消息
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    
    // 监听后台消息点击
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);
  }
  
  void _handleForegroundMessage(RemoteMessage message) {
    print('收到前台通知: ${message.notification?.title}');
    
    // 显示应用内通知
    _showInAppNotification(message);
  }
  
  void _handleBackgroundMessage(RemoteMessage message) {
    print('用户点击了后台通知: ${message.notification?.title}');
    
    // 导航到相应页面
    final articleId = message.data['article_id'];
    if (articleId != null) {
      _navigateToArticle(articleId);
    }
  }
  
  void _showInAppNotification(RemoteMessage message) {
    // 实现应用内通知显示逻辑
  }
  
  void _navigateToArticle(String articleId) {
    // 实现导航逻辑
  }
}
```

## 多平台支持

### 平台特定配置

```dart
import 'dart:io';
import 'package:flutter/foundation.dart';

class PlatformSpecificConfig {
  static Dio createPlatformOptimizedDio() {
    final dio = Dio();
    
    if (kIsWeb) {
      // Web 平台配置
      dio.options.connectTimeout = Duration(seconds: 10);
      dio.options.receiveTimeout = Duration(seconds: 30);
    } else if (Platform.isIOS) {
      // iOS 平台配置
      dio.options.connectTimeout = Duration(seconds: 15);
      dio.options.receiveTimeout = Duration(seconds: 45);
    } else if (Platform.isAndroid) {
      // Android 平台配置
      dio.options.connectTimeout = Duration(seconds: 20);
      dio.options.receiveTimeout = Duration(seconds: 60);
    }
    
    return dio;
  }
}
```

### 响应式设计

```dart
class ResponsiveNewsLayout extends StatelessWidget {
  final List<Article> articles;
  
  const ResponsiveNewsLayout({Key? key, required this.articles}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 800) {
          // 桌面布局
          return _buildDesktopLayout();
        } else if (constraints.maxWidth > 600) {
          // 平板布局
          return _buildTabletLayout();
        } else {
          // 手机布局
          return _buildMobileLayout();
        }
      },
    );
  }
  
  Widget _buildDesktopLayout() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: articles.length,
      itemBuilder: (context, index) => NewsCard(articles[index]),
    );
  }
  
  Widget _buildTabletLayout() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: articles.length,
      itemBuilder: (context, index) => NewsCard(articles[index]),
    );
  }
  
  Widget _buildMobileLayout() {
    return ListView.builder(
      itemCount: articles.length,
      itemBuilder: (context, index) => NewsListItem(articles[index]),
    );
  }
}
```

## 测试

### Widget 测试

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

class MockNewsApi extends Mock implements DefaultApi {}

void main() {
  group('NewsProvider Tests', () {
    late MockNewsApi mockApi;
    late NewsProvider newsProvider;
    
    setUp(() {
      mockApi = MockNewsApi();
      newsProvider = NewsProvider(mockApi);
    });
    
    testWidgets('should load news successfully', (WidgetTester tester) async {
      // 模拟 API 响应
      final mockResponse = ArticleListResponse(
        success: true,
        data: [
          Article(id: '1', title: '测试文章', category: 'tech'),
        ],
      );
      
      when(mockApi.apiV1ArticlesGet()).thenAnswer((_) async => mockResponse);
      
      // 构建 Widget
      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider.value(
            value: newsProvider,
            child: NewsListWidget(),
          ),
        ),
      );
      
      // 触发加载
      newsProvider.loadNews();
      await tester.pump();
      
      // 验证结果
      expect(find.text('测试文章'), findsOneWidget);
    });
  });
}
```

### 集成测试

```dart
import 'package:integration_test/integration_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  
  group('InfoNews App Integration Tests', () {
    testWidgets('complete news flow test', (WidgetTester tester) async {
      // 启动应用
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();
      
      // 等待新闻加载
      await tester.pump(Duration(seconds: 2));
      
      // 验证新闻列表显示
      expect(find.byType(ListView), findsOneWidget);
      
      // 点击第一篇文章
      await tester.tap(find.byType(ListTile).first);
      await tester.pumpAndSettle();
      
      // 验证文章详情页
      expect(find.text('文章详情'), findsOneWidget);
      
      // 测试搜索功能
      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();
      
      await tester.enterText(find.byType(TextField), '科技');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      
      // 验证搜索结果
      expect(find.byType(ListView), findsOneWidget);
    });
  });
}
```

## 要求

- **Flutter**: 3.0.0+
- **Dart**: 2.17.0+
- **iOS**: 11.0+
- **Android**: API 21+ (Android 5.0)

## 依赖包

```yaml
dependencies:
  flutter:
    sdk: flutter
  infonews_sdk: ^1.0.0
  dio: ^5.0.0
  provider: ^6.0.0  # 或 flutter_bloc: ^8.0.0
  connectivity_plus: ^4.0.0
  sqflite: ^2.0.0
  cached_network_image: ^3.0.0
  flutter_secure_storage: ^9.0.0
  firebase_messaging: ^14.0.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  mockito: ^5.0.0
  integration_test:
    sdk: flutter
```

## 常见问题

### Q: 如何处理不同平台的网络配置？

A: 使用平台检测来配置不同的网络参数：

```dart
Duration getTimeoutForPlatform() {
  if (kIsWeb) return Duration(seconds: 10);
  if (Platform.isIOS) return Duration(seconds: 15);
  if (Platform.isAndroid) return Duration(seconds: 20);
  return Duration(seconds: 30);
}
```

### Q: 如何实现下拉刷新？

A: 使用 `RefreshIndicator`：

```dart
RefreshIndicator(
  onRefresh: () async {
    await newsProvider.loadNews();
  },
  child: ListView.builder(...),
)
```

## 更多资源

- [完整 API 文档](../api/openapi.md)
- [Flutter 官方文档](https://flutter.dev/docs)
- [GitHub 仓库](https://github.com/infonity-ai/InfoNews)
- [问题反馈](https://github.com/infonity-ai/InfoNews/issues)
