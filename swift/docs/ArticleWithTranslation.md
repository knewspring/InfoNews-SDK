# ArticleWithTranslation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **UUID** | 文章唯一标识符 | 
**title** | **String** | 文章标题 | 
**content** | **String** | 文章内容摘要 | 
**url** | **String** | 文章原始链接 | 
**author** | **String** | 文章作者 | [optional] 
**category** | **String** | 文章分类 | [optional] 
**language** | **String** | 文章语言 | [optional] 
**publishedAt** | **Date** | 文章发布时间 | 
**createdAt** | **Date** | 记录创建时间 | 
**updatedAt** | **Date** | 记录更新时间 | [optional] 
**channelId** | **UUID** | 所属频道ID | [optional] 
**channel** | [**Channel**](Channel.md) |  | [optional] 
**sourceId** | **UUID** | 新闻源ID | [optional] 
**source** | [**Source**](Source.md) |  | [optional] 
**tags** | **[String]** | 文章标签 | [optional] 
**summary** | **String** | 文章摘要 | [optional] 
**imageUrl** | **String** | 文章配图URL | [optional] 
**regionCodes** | **[String]** | 文章可见地区 | [optional] 
**primaryLanguage** | **String** | 文章主要语言 | [optional] 
**topicTags** | **[String]** | 主题标签 | [optional] 
**qualityScore** | **Float** | 文章质量分数 | [optional] 
**geoVisibilityPolicy** | **String** | 地理可见性策略 | [optional] 
**translation** | [**ArticleTranslation**](ArticleTranslation.md) |  | [optional] 
**relevanceScore** | **Float** | 相关性分数 | [optional] 
**displayLanguage** | **String** | 显示语言 | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


