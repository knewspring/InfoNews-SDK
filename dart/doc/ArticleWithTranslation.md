# infonews_sdk.model.ArticleWithTranslation

## Load the model package
```dart
import 'package:infonews_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | 文章唯一标识符 | 
**title** | **String** | 文章标题 | 
**content** | **String** | 文章内容摘要 | 
**url** | **String** | 文章原始链接 | 
**author** | **String** | 文章作者 | [optional] 
**category** | **String** | 文章分类 | [optional] 
**language** | **String** | 文章语言 | [optional] 
**publishedAt** | [**DateTime**](DateTime.md) | 文章发布时间 | 
**createdAt** | [**DateTime**](DateTime.md) | 记录创建时间 | 
**updatedAt** | [**DateTime**](DateTime.md) | 记录更新时间 | [optional] 
**channelId** | **String** | 所属频道ID | [optional] 
**channel** | [**Channel**](Channel.md) |  | [optional] 
**sourceId** | **String** | 新闻源ID | [optional] 
**source_** | [**ModelSource**](ModelSource.md) |  | [optional] 
**tags** | **List<String>** | 文章标签 | [optional] [default to const []]
**summary** | **String** | 文章摘要 | [optional] 
**imageUrl** | **String** | 文章配图URL | [optional] 
**regionCodes** | **List<String>** | 文章可见地区 | [optional] [default to const []]
**primaryLanguage** | **String** | 文章主要语言 | [optional] 
**topicTags** | **List<String>** | 主题标签 | [optional] [default to const []]
**qualityScore** | **double** | 文章质量分数 | [optional] 
**geoVisibilityPolicy** | **String** | 地理可见性策略 | [optional] 
**translation** | [**ArticleTranslation**](ArticleTranslation.md) |  | [optional] 
**relevanceScore** | **double** | 相关性分数 | [optional] 
**displayLanguage** | **String** | 显示语言 | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


