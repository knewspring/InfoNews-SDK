
# ArticleWithTranslation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | [**java.util.UUID**](java.util.UUID.md) | 文章唯一标识符 | 
**title** | **kotlin.String** | 文章标题 | 
**content** | **kotlin.String** | 文章内容摘要 | 
**url** | **kotlin.String** | 文章原始链接 | 
**publishedAt** | [**java.time.OffsetDateTime**](java.time.OffsetDateTime.md) | 文章发布时间 | 
**createdAt** | [**java.time.OffsetDateTime**](java.time.OffsetDateTime.md) | 记录创建时间 | 
**author** | **kotlin.String** | 文章作者 |  [optional]
**category** | **kotlin.String** | 文章分类 |  [optional]
**language** | **kotlin.String** | 文章语言 |  [optional]
**updatedAt** | [**java.time.OffsetDateTime**](java.time.OffsetDateTime.md) | 记录更新时间 |  [optional]
**channelId** | [**java.util.UUID**](java.util.UUID.md) | 所属频道ID |  [optional]
**channel** | [**Channel**](Channel.md) |  |  [optional]
**sourceId** | [**java.util.UUID**](java.util.UUID.md) | 新闻源ID |  [optional]
**source** | [**Source**](Source.md) |  |  [optional]
**tags** | **kotlin.collections.List&lt;kotlin.String&gt;** | 文章标签 |  [optional]
**summary** | **kotlin.String** | 文章摘要 |  [optional]
**imageUrl** | **kotlin.String** | 文章配图URL |  [optional]
**regionCodes** | **kotlin.collections.List&lt;kotlin.String&gt;** | 文章可见地区 |  [optional]
**primaryLanguage** | **kotlin.String** | 文章主要语言 |  [optional]
**topicTags** | **kotlin.collections.List&lt;kotlin.String&gt;** | 主题标签 |  [optional]
**qualityScore** | **kotlin.Float** | 文章质量分数 |  [optional]
**geoVisibilityPolicy** | [**inline**](#GeoVisibilityPolicy) | 地理可见性策略 |  [optional]
**translation** | [**ArticleTranslation**](ArticleTranslation.md) |  |  [optional]
**relevanceScore** | **kotlin.Float** | 相关性分数 |  [optional]
**displayLanguage** | **kotlin.String** | 显示语言 |  [optional]


<a id="GeoVisibilityPolicy"></a>
## Enum: geo_visibility_policy
Name | Value
---- | -----
geoVisibilityPolicy | public, region_only, whitelist, blacklist



