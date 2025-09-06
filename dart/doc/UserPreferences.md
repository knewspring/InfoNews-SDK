# infonews_sdk.model.UserPreferences

## Load the model package
```dart
import 'package:infonews_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | 偏好设置ID | 
**userId** | **String** | 用户ID | 
**preferredLanguages** | **List<String>** | 首选语言列表（按优先级排序） | [default to const []]
**translationMode** | **String** | 翻译模式 | 
**regionCode** | **String** | 用户所在地区 | 
**timezone** | **String** | 用户时区 | [optional] 
**quietHoursStart** | **String** | 安静时段开始时间 | [optional] 
**quietHoursEnd** | **String** | 安静时段结束时间 | [optional] 
**pushEnabled** | **bool** | 是否启用推送 | [optional] 
**pushChannels** | **List<String>** | 推送渠道 | [optional] [default to const []]
**interests** | **List<String>** | 用户兴趣标签 | [optional] [default to const []]
**blockedTopics** | **List<String>** | 屏蔽的主题 | [optional] [default to const []]
**blockedSources** | **List<String>** | 屏蔽的新闻源 | [optional] [default to const []]
**createdAt** | [**DateTime**](DateTime.md) | 创建时间 | [optional] 
**updatedAt** | [**DateTime**](DateTime.md) | 更新时间 | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


