---
sidebar_position: 5
---

# TypeScript SDK

基于 TypeScript 和 Axios 的 InfoNews API 客户端 SDK，支持 Web 浏览器和 Node.js 环境。

## 安装

### npm

```bash
npm install infonews-sdk
```

### yarn

```bash
yarn add infonews-sdk
```

## 基本用法

### 初始化客户端

```typescript
import { DefaultApi, Configuration } from 'infonews-sdk';

// 配置 API 客户端
const configuration = new Configuration({
  basePath: 'https://api.infonews.com',
  apiKey: 'your-api-key-here',
});

// 创建 API 实例
const newsApi = new DefaultApi(configuration);
```

### 获取新闻文章

```typescript
async function fetchNews(category?: string): Promise<void> {
  try {
    const response = await newsApi.apiV1ArticlesGet({
      page: 1,
      limit: 20,
      category: category,
    });
    
    if (response.data.success) {
      const articles = response.data.data || [];
      
      articles.forEach(article => {
        console.log(`标题: ${article.title}`);
        console.log(`分类: ${article.category}`);
      });
    }
  } catch (error) {
    console.error('获取文章失败:', error);
  }
}
```

### 搜索文章

```typescript
async function searchNews(query: string): Promise<Article[]> {
  try {
    const response = await newsApi.apiV1ArticlesSearchGet({
      query: query,
      language: 'zh-CN',
      page: 1,
      limit: 10,
    });
    
    return response.data.data || [];
  } catch (error) {
    console.error('搜索失败:', error);
    return [];
  }
}
```

## React 集成

### 使用 Hooks

```typescript
import React, { useState, useEffect } from 'react';
import { Article, DefaultApi } from 'infonews-sdk';

interface UseNewsResult {
  articles: Article[];
  loading: boolean;
  error: string | null;
  loadNews: (category?: string) => Promise<void>;
}

function useNews(newsApi: DefaultApi): UseNewsResult {
  const [articles, setArticles] = useState<Article[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  
  const loadNews = async (category?: string) => {
    setLoading(true);
    setError(null);
    
    try {
      const response = await newsApi.apiV1ArticlesGet({
        category: category,
        page: 1,
        limit: 20,
      });
      
      setArticles(response.data.data || []);
    } catch (err) {
      setError(err instanceof Error ? err.message : '未知错误');
    } finally {
      setLoading(false);
    }
  };
  
  return { articles, loading, error, loadNews };
}

// 使用示例
function NewsComponent({ newsApi }: { newsApi: DefaultApi }) {
  const { articles, loading, error, loadNews } = useNews(newsApi);
  
  useEffect(() => {
    loadNews();
  }, []);
  
  if (loading) return <div>加载中...</div>;
  if (error) return <div>错误: {error}</div>;
  
  return (
    <div>
      {articles.map(article => (
        <div key={article.id}>
          <h3>{article.title}</h3>
          <p>{article.summary}</p>
        </div>
      ))}
    </div>
  );
}
```

### 使用 Context

```typescript
import React, { createContext, useContext, useReducer } from 'react';

interface NewsState {
  articles: Article[];
  loading: boolean;
  error: string | null;
}

type NewsAction =
  | { type: 'LOADING' }
  | { type: 'SUCCESS'; articles: Article[] }
  | { type: 'ERROR'; error: string };

const NewsContext = createContext<{
  state: NewsState;
  dispatch: React.Dispatch<NewsAction>;
  newsApi: DefaultApi;
} | null>(null);

function newsReducer(state: NewsState, action: NewsAction): NewsState {
  switch (action.type) {
    case 'LOADING':
      return { ...state, loading: true, error: null };
    case 'SUCCESS':
      return { ...state, loading: false, articles: action.articles };
    case 'ERROR':
      return { ...state, loading: false, error: action.error };
    default:
      return state;
  }
}

export function NewsProvider({ children, newsApi }: {
  children: React.ReactNode;
  newsApi: DefaultApi;
}) {
  const [state, dispatch] = useReducer(newsReducer, {
    articles: [],
    loading: false,
    error: null,
  });
  
  return (
    <NewsContext.Provider value={{ state, dispatch, newsApi }}>
      {children}
    </NewsContext.Provider>
  );
}

export function useNewsContext() {
  const context = useContext(NewsContext);
  if (!context) {
    throw new Error('useNewsContext must be used within NewsProvider');
  }
  return context;
}
```

## Vue.js 集成

### 使用 Composition API

```typescript
import { ref, onMounted } from 'vue';
import { Article, DefaultApi } from 'infonews-sdk';

export function useNews(newsApi: DefaultApi) {
  const articles = ref<Article[]>([]);
  const loading = ref(false);
  const error = ref<string | null>(null);
  
  const loadNews = async (category?: string) => {
    loading.value = true;
    error.value = null;
    
    try {
      const response = await newsApi.apiV1ArticlesGet({
        category: category,
        page: 1,
        limit: 20,
      });
      
      articles.value = response.data.data || [];
    } catch (err) {
      error.value = err instanceof Error ? err.message : '未知错误';
    } finally {
      loading.value = false;
    }
  };
  
  return {
    articles: readonly(articles),
    loading: readonly(loading),
    error: readonly(error),
    loadNews,
  };
}

// 在组件中使用
export default defineComponent({
  setup() {
    const newsApi = new DefaultApi(configuration);
    const { articles, loading, error, loadNews } = useNews(newsApi);
    
    onMounted(() => {
      loadNews();
    });
    
    return {
      articles,
      loading,
      error,
      loadNews,
    };
  },
});
```

### 使用 Pinia

```typescript
import { defineStore } from 'pinia';

export const useNewsStore = defineStore('news', () => {
  const articles = ref<Article[]>([]);
  const loading = ref(false);
  const error = ref<string | null>(null);
  
  const newsApi = new DefaultApi(configuration);
  
  async function loadNews(category?: string) {
    loading.value = true;
    error.value = null;
    
    try {
      const response = await newsApi.apiV1ArticlesGet({
        category: category,
        page: 1,
        limit: 20,
      });
      
      articles.value = response.data.data || [];
    } catch (err) {
      error.value = err instanceof Error ? err.message : '未知错误';
    } finally {
      loading.value = false;
    }
  }
  
  return {
    articles: readonly(articles),
    loading: readonly(loading),
    error: readonly(error),
    loadNews,
  };
});
```

## Node.js 后端集成

### Express.js 中间件

```typescript
import express from 'express';
import { DefaultApi, Configuration } from 'infonews-sdk';

const app = express();

// 创建 InfoNews API 客户端
const newsApi = new DefaultApi(new Configuration({
  basePath: 'https://api.infonews.com',
  apiKey: process.env.INFONEWS_API_KEY,
}));

// 新闻代理中间件
app.get('/api/news', async (req, res) => {
  try {
    const { category, page = 1, limit = 20 } = req.query;
    
    const response = await newsApi.apiV1ArticlesGet({
      category: category as string,
      page: Number(page),
      limit: Number(limit),
    });
    
    res.json(response.data);
  } catch (error) {
    console.error('获取新闻失败:', error);
    res.status(500).json({ error: '服务器内部错误' });
  }
});

app.listen(3000, () => {
  console.log('服务器运行在端口 3000');
});
```

### 缓存策略

```typescript
import NodeCache from 'node-cache';

class NewsService {
  private cache = new NodeCache({ stdTTL: 300 }); // 5分钟缓存
  
  constructor(private newsApi: DefaultApi) {}
  
  async getNews(category?: string, page = 1, limit = 20): Promise<Article[]> {
    const cacheKey = `news_${category}_${page}_${limit}`;
    
    // 尝试从缓存获取
    const cached = this.cache.get<Article[]>(cacheKey);
    if (cached) {
      return cached;
    }
    
    // 从 API 获取
    try {
      const response = await this.newsApi.apiV1ArticlesGet({
        category,
        page,
        limit,
      });
      
      const articles = response.data.data || [];
      
      // 缓存结果
      this.cache.set(cacheKey, articles);
      
      return articles;
    } catch (error) {
      console.error('获取新闻失败:', error);
      throw error;
    }
  }
}
```

## 错误处理

```typescript
import { AxiosError } from 'axios';

class NewsApiError extends Error {
  constructor(
    message: string,
    public statusCode?: number,
    public code?: string
  ) {
    super(message);
    this.name = 'NewsApiError';
  }
}

async function safeApiCall<T>(apiCall: () => Promise<T>): Promise<T> {
  try {
    return await apiCall();
  } catch (error) {
    if (error instanceof AxiosError) {
      const statusCode = error.response?.status;
      
      switch (statusCode) {
        case 401:
          throw new NewsApiError('认证失败，请检查 API Key', 401, 'UNAUTHORIZED');
        case 404:
          throw new NewsApiError('资源未找到', 404, 'NOT_FOUND');
        case 429:
          throw new NewsApiError('请求过于频繁，请稍后重试', 429, 'RATE_LIMITED');
        case 500:
          throw new NewsApiError('服务器内部错误', 500, 'INTERNAL_ERROR');
        default:
          throw new NewsApiError(
            `网络错误: ${error.message}`,
            statusCode,
            'NETWORK_ERROR'
          );
      }
    }
    
    throw new NewsApiError('未知错误', undefined, 'UNKNOWN_ERROR');
  }
}

// 使用示例
async function getNewsWithErrorHandling(category?: string) {
  return await safeApiCall(() =>
    newsApi.apiV1ArticlesGet({ category })
  );
}
```

## 性能优化

### 请求拦截器

```typescript
import axios, { AxiosRequestConfig, AxiosResponse } from 'axios';

// 请求拦截器
axios.interceptors.request.use(
  (config: AxiosRequestConfig) => {
    // 添加请求时间戳
    config.metadata = { startTime: Date.now() };
    
    // 添加请求 ID
    config.headers['X-Request-ID'] = generateRequestId();
    
    console.log(`发送请求: ${config.method?.toUpperCase()} ${config.url}`);
    return config;
  },
  (error) => {
    return Promise.reject(error);
  }
);

// 响应拦截器
axios.interceptors.response.use(
  (response: AxiosResponse) => {
    const duration = Date.now() - response.config.metadata.startTime;
    console.log(`请求完成: ${response.config.url} (${duration}ms)`);
    
    return response;
  },
  (error) => {
    const duration = Date.now() - error.config?.metadata?.startTime;
    console.error(`请求失败: ${error.config?.url} (${duration}ms)`);
    
    return Promise.reject(error);
  }
);

function generateRequestId(): string {
  return Math.random().toString(36).substr(2, 9);
}
```

### 请求去重

```typescript
class RequestDeduplicator {
  private pendingRequests = new Map<string, Promise<any>>();
  
  async deduplicate<T>(key: string, request: () => Promise<T>): Promise<T> {
    if (this.pendingRequests.has(key)) {
      return this.pendingRequests.get(key) as Promise<T>;
    }
    
    const promise = request().finally(() => {
      this.pendingRequests.delete(key);
    });
    
    this.pendingRequests.set(key, promise);
    return promise;
  }
}

const deduplicator = new RequestDeduplicator();

// 使用示例
async function getNewsWithDeduplication(category?: string): Promise<Article[]> {
  return deduplicator.deduplicate(
    `news_${category}`,
    async () => {
      const response = await newsApi.apiV1ArticlesGet({ category });
      return response.data.data || [];
    }
  );
}
```

## 浏览器优化

### Service Worker 缓存

```typescript
// service-worker.ts
const CACHE_NAME = 'infonews-api-v1';
const API_CACHE_URLS = [
  '/api/v1/articles',
  '/api/v1/sources',
  '/api/v1/channels',
];

self.addEventListener('fetch', (event: FetchEvent) => {
  const url = new URL(event.request.url);
  
  // 只缓存 GET 请求的 API 数据
  if (event.request.method === 'GET' && 
      API_CACHE_URLS.some(path => url.pathname.startsWith(path))) {
    
    event.respondWith(
      caches.open(CACHE_NAME).then(cache => {
        return cache.match(event.request).then(response => {
          if (response) {
            // 返回缓存的响应，同时在后台更新
            fetch(event.request).then(fetchResponse => {
              cache.put(event.request, fetchResponse.clone());
            });
            return response;
          }
          
          // 缓存中没有，从网络获取并缓存
          return fetch(event.request).then(fetchResponse => {
            cache.put(event.request, fetchResponse.clone());
            return fetchResponse;
          });
        });
      })
    );
  }
});
```

### IndexedDB 离线存储

```typescript
import { openDB, DBSchema, IDBPDatabase } from 'idb';

interface NewsDB extends DBSchema {
  articles: {
    key: string;
    value: {
      id: string;
      title: string;
      content: string;
      category: string;
      publishedAt: string;
      cachedAt: number;
    };
  };
}

class NewsOfflineStorage {
  private db: Promise<IDBPDatabase<NewsDB>>;
  
  constructor() {
    this.db = openDB<NewsDB>('NewsDB', 1, {
      upgrade(db) {
        db.createObjectStore('articles', { keyPath: 'id' });
      },
    });
  }
  
  async cacheArticles(articles: Article[]): Promise<void> {
    const db = await this.db;
    const tx = db.transaction('articles', 'readwrite');
    
    for (const article of articles) {
      await tx.store.put({
        id: article.id || '',
        title: article.title || '',
        content: article.content || '',
        category: article.category || '',
        publishedAt: article.publishedAt || '',
        cachedAt: Date.now(),
      });
    }
    
    await tx.done;
  }
  
  async getCachedArticles(): Promise<Article[]> {
    const db = await this.db;
    const cachedArticles = await db.getAll('articles');
    
    return cachedArticles.map(cached => ({
      id: cached.id,
      title: cached.title,
      content: cached.content,
      category: cached.category,
      publishedAt: cached.publishedAt,
    }));
  }
  
  async clearExpiredCache(maxAge = 24 * 60 * 60 * 1000): Promise<void> {
    const db = await this.db;
    const tx = db.transaction('articles', 'readwrite');
    const store = tx.store;
    
    const cursor = await store.openCursor();
    const cutoff = Date.now() - maxAge;
    
    while (cursor) {
      if (cursor.value.cachedAt < cutoff) {
        await cursor.delete();
      }
      await cursor.continue();
    }
    
    await tx.done;
  }
}
```

## 实时更新

### WebSocket 连接

```typescript
class NewsWebSocketClient {
  private ws: WebSocket | null = null;
  private listeners: Map<string, Set<Function>> = new Map();
  
  connect(url: string = 'wss://api.infonews.com/ws'): void {
    this.ws = new WebSocket(url);
    
    this.ws.onopen = () => {
      console.log('WebSocket 连接已建立');
    };
    
    this.ws.onmessage = (event) => {
      try {
        const data = JSON.parse(event.data);
        this.emit(data.type, data.payload);
      } catch (error) {
        console.error('解析 WebSocket 消息失败:', error);
      }
    };
    
    this.ws.onclose = () => {
      console.log('WebSocket 连接已关闭');
      // 自动重连
      setTimeout(() => this.connect(url), 5000);
    };
    
    this.ws.onerror = (error) => {
      console.error('WebSocket 错误:', error);
    };
  }
  
  on(event: string, listener: Function): void {
    if (!this.listeners.has(event)) {
      this.listeners.set(event, new Set());
    }
    this.listeners.get(event)!.add(listener);
  }
  
  off(event: string, listener: Function): void {
    this.listeners.get(event)?.delete(listener);
  }
  
  private emit(event: string, data: any): void {
    this.listeners.get(event)?.forEach(listener => {
      try {
        listener(data);
      } catch (error) {
        console.error('WebSocket 事件处理错误:', error);
      }
    });
  }
  
  disconnect(): void {
    this.ws?.close();
    this.listeners.clear();
  }
}

// 使用示例
const wsClient = new NewsWebSocketClient();
wsClient.connect();

wsClient.on('new_article', (article: Article) => {
  console.log('收到新文章:', article.title);
  // 更新 UI
});
```

### Server-Sent Events

```typescript
class NewsEventSource {
  private eventSource: EventSource | null = null;
  
  connect(url: string = 'https://api.infonews.com/events'): void {
    this.eventSource = new EventSource(url);
    
    this.eventSource.onopen = () => {
      console.log('SSE 连接已建立');
    };
    
    this.eventSource.addEventListener('article', (event) => {
      try {
        const article = JSON.parse(event.data);
        this.handleNewArticle(article);
      } catch (error) {
        console.error('解析文章数据失败:', error);
      }
    });
    
    this.eventSource.onerror = (error) => {
      console.error('SSE 错误:', error);
    };
  }
  
  private handleNewArticle(article: Article): void {
    // 处理新文章
    console.log('收到新文章:', article.title);
  }
  
  disconnect(): void {
    this.eventSource?.close();
  }
}
```

## 安全特性

### 请求签名

```typescript
import CryptoJS from 'crypto-js';

class SecureNewsApi {
  constructor(
    private apiKey: string,
    private secretKey: string,
    private newsApi: DefaultApi
  ) {}
  
  private generateSignature(endpoint: string, timestamp: number): string {
    const data = `${endpoint}:${timestamp}`;
    return CryptoJS.HmacSHA256(data, this.secretKey).toString();
  }
  
  private addSecurityHeaders(config: any): any {
    const timestamp = Date.now();
    const signature = this.generateSignature(config.url, timestamp);
    
    return {
      ...config,
      headers: {
        ...config.headers,
        'X-API-Key': this.apiKey,
        'X-Timestamp': timestamp.toString(),
        'X-Signature': signature,
      },
    };
  }
  
  async getArticles(params: any): Promise<Article[]> {
    const config = this.addSecurityHeaders({ url: '/api/v1/articles' });
    // 使用安全配置调用 API
    const response = await this.newsApi.apiV1ArticlesGet(params);
    return response.data.data || [];
  }
}
```

### CSP 配置

```typescript
// Content Security Policy 配置
const cspConfig = {
  'default-src': ["'self'"],
  'script-src': ["'self'", "'unsafe-inline'"],
  'style-src': ["'self'", "'unsafe-inline'"],
  'img-src': ["'self'", 'data:', 'https:'],
  'connect-src': ["'self'", 'https://api.infonews.com', 'wss://api.infonews.com'],
  'font-src': ["'self'"],
  'object-src': ["'none'"],
  'base-uri': ["'self'"],
  'form-action': ["'self'"],
};

// 应用 CSP
function applyCsp(): void {
  const meta = document.createElement('meta');
  meta.httpEquiv = 'Content-Security-Policy';
  meta.content = Object.entries(cspConfig)
    .map(([directive, sources]) => `${directive} ${sources.join(' ')}`)
    .join('; ');
  
  document.head.appendChild(meta);
}
```

## 测试

### Jest 单元测试

```typescript
import { DefaultApi } from 'infonews-sdk';
import axios from 'axios';

jest.mock('axios');
const mockedAxios = axios as jest.Mocked<typeof axios>;

describe('NewsApi', () => {
  let newsApi: DefaultApi;
  
  beforeEach(() => {
    newsApi = new DefaultApi();
    mockedAxios.get.mockClear();
  });
  
  test('should fetch articles successfully', async () => {
    const mockResponse = {
      data: {
        success: true,
        data: [
          { id: '1', title: '测试文章', category: 'tech' }
        ],
      },
    };
    
    mockedAxios.get.mockResolvedValue(mockResponse);
    
    const response = await newsApi.apiV1ArticlesGet();
    
    expect(mockedAxios.get).toHaveBeenCalledWith('/api/v1/articles', {
      params: undefined,
    });
    expect(response.data.data).toHaveLength(1);
    expect(response.data.data![0].title).toBe('测试文章');
  });
  
  test('should handle API errors', async () => {
    mockedAxios.get.mockRejectedValue(new Error('Network Error'));
    
    await expect(newsApi.apiV1ArticlesGet()).rejects.toThrow('Network Error');
  });
});
```

### Cypress E2E 测试

```typescript
// cypress/integration/news.spec.ts
describe('InfoNews App', () => {
  beforeEach(() => {
    // 拦截 API 请求
    cy.intercept('GET', '/api/v1/articles*', {
      fixture: 'articles.json'
    }).as('getArticles');
    
    cy.visit('/');
  });
  
  it('should display news articles', () => {
    cy.wait('@getArticles');
    cy.get('[data-testid="article-list"]').should('be.visible');
    cy.get('[data-testid="article-item"]').should('have.length.greaterThan', 0);
  });
  
  it('should search articles', () => {
    cy.get('[data-testid="search-input"]').type('科技');
    cy.get('[data-testid="search-button"]').click();
    
    cy.wait('@getArticles');
    cy.get('[data-testid="search-results"]').should('be.visible');
  });
});
```

## 部署配置

### 环境变量

```typescript
// config.ts
interface Config {
  apiBaseUrl: string;
  apiKey: string;
  wsUrl: string;
  enableCache: boolean;
  cacheTimeout: number;
}

const config: Config = {
  apiBaseUrl: process.env.NEXT_PUBLIC_API_BASE_URL || 'https://api.infonews.com',
  apiKey: process.env.NEXT_PUBLIC_API_KEY || '',
  wsUrl: process.env.NEXT_PUBLIC_WS_URL || 'wss://api.infonews.com/ws',
  enableCache: process.env.NODE_ENV === 'production',
  cacheTimeout: parseInt(process.env.CACHE_TIMEOUT || '300000'), // 5分钟
};

export default config;
```

### Webpack 配置

```typescript
// webpack.config.js
module.exports = {
  // ... 其他配置
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'src'),
      'infonews-sdk': path.resolve(__dirname, 'node_modules/infonews-sdk'),
    },
  },
  externals: {
    // 在 Node.js 环境中排除浏览器特定的依赖
    'dom': 'commonjs dom',
  },
  optimization: {
    splitChunks: {
      chunks: 'all',
      cacheGroups: {
        infonews: {
          test: /[\\/]node_modules[\\/]infonews-sdk[\\/]/,
          name: 'infonews-sdk',
          chunks: 'all',
        },
      },
    },
  },
};
```

## 要求

- **Node.js**: 16.0.0+
- **TypeScript**: 4.9.0+
- **浏览器**: 现代浏览器（支持 ES2020）

## 常见问题

### Q: 如何处理 CORS 问题？

A: 在开发环境中，可以使用代理：

```typescript
// vite.config.ts
export default defineConfig({
  server: {
    proxy: {
      '/api': {
        target: 'https://api.infonews.com',
        changeOrigin: true,
        rewrite: (path) => path.replace(/^\/api/, '/api'),
      },
    },
  },
});
```

### Q: 如何实现自动重试？

A: 可以使用 axios-retry：

```typescript
import axiosRetry from 'axios-retry';

axiosRetry(axios, {
  retries: 3,
  retryDelay: axiosRetry.exponentialDelay,
  retryCondition: (error) => {
    return axiosRetry.isNetworkOrIdempotentRequestError(error) ||
           error.response?.status === 429;
  },
});
```

## 更多资源

- [完整 API 文档](../api/openapi.md)
- [TypeScript 官方文档](https://www.typescriptlang.org/docs/)
- [Axios 文档](https://axios-http.com/docs/intro)
- [GitHub 仓库](https://github.com/infonity-ai/InfoNews)
- [问题反馈](https://github.com/infonity-ai/InfoNews/issues)
