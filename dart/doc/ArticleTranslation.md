# infonews_sdk.model.ArticleTranslation

## Load the model package
```dart
import 'package:infonews_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | 翻译ID | 
**articleId** | **String** | 原文文章ID | 
**languageCode** | **String** | 语言代码 | 
**title** | **String** | 翻译后的标题 | 
**content** | **String** | 翻译后的内容 | 
**summary** | **String** | 翻译后的摘要 | [optional] 
**tags** | **List<String>** | 翻译后的标签 | [optional] [default to const []]
**translatedAt** | [**DateTime**](DateTime.md) | 翻译时间 | [optional] 
**translator** | **String** | 翻译器标识 | [optional] 
**qualityScore** | **double** | 翻译质量分数 | [optional] 
**createdAt** | [**DateTime**](DateTime.md) | 创建时间 | [optional] 
**updatedAt** | [**DateTime**](DateTime.md) | 更新时间 | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


