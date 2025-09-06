
# ArticleTranslation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | [**java.util.UUID**](java.util.UUID.md) | 翻译ID | 
**articleId** | [**java.util.UUID**](java.util.UUID.md) | 原文文章ID | 
**languageCode** | **kotlin.String** | 语言代码 | 
**title** | **kotlin.String** | 翻译后的标题 | 
**content** | **kotlin.String** | 翻译后的内容 | 
**summary** | **kotlin.String** | 翻译后的摘要 |  [optional]
**tags** | **kotlin.collections.List&lt;kotlin.String&gt;** | 翻译后的标签 |  [optional]
**translatedAt** | [**java.time.OffsetDateTime**](java.time.OffsetDateTime.md) | 翻译时间 |  [optional]
**translator** | **kotlin.String** | 翻译器标识 |  [optional]
**qualityScore** | **kotlin.Float** | 翻译质量分数 |  [optional]
**createdAt** | [**java.time.OffsetDateTime**](java.time.OffsetDateTime.md) | 创建时间 |  [optional]
**updatedAt** | [**java.time.OffsetDateTime**](java.time.OffsetDateTime.md) | 更新时间 |  [optional]



