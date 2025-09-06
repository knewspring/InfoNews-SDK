# InfoNews.SDK.Model.ArticleWithTranslation

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **Guid** | 文章唯一标识符 | 
**Title** | **string** | 文章标题 | 
**Content** | **string** | 文章内容摘要 | 
**Url** | **string** | 文章原始链接 | 
**Author** | **string** | 文章作者 | [optional] 
**Category** | **string** | 文章分类 | [optional] 
**Language** | **string** | 文章语言 | [optional] 
**PublishedAt** | **DateTime** | 文章发布时间 | 
**CreatedAt** | **DateTime** | 记录创建时间 | 
**UpdatedAt** | **DateTime** | 记录更新时间 | [optional] 
**ChannelId** | **Guid** | 所属频道ID | [optional] 
**Channel** | [**Channel**](Channel.md) |  | [optional] 
**SourceId** | **Guid** | 新闻源ID | [optional] 
**Source** | [**Source**](Source.md) |  | [optional] 
**Tags** | **List&lt;string&gt;** | 文章标签 | [optional] 
**Summary** | **string** | 文章摘要 | [optional] 
**ImageUrl** | **string** | 文章配图URL | [optional] 
**RegionCodes** | **List&lt;string&gt;** | 文章可见地区 | [optional] 
**PrimaryLanguage** | **string** | 文章主要语言 | [optional] 
**TopicTags** | **List&lt;string&gt;** | 主题标签 | [optional] 
**QualityScore** | **float** | 文章质量分数 | [optional] 
**GeoVisibilityPolicy** | **string** | 地理可见性策略 | [optional] 
**Translation** | [**ArticleTranslation**](ArticleTranslation.md) |  | [optional] 
**RelevanceScore** | **float** | 相关性分数 | [optional] 
**DisplayLanguage** | **string** | 显示语言 | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

