# infonews_sdk.model.UserEventRequest

## Load the model package
```dart
import 'package:infonews_sdk/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**userId** | **String** | 用户ID（可选，匿名用户不提供） | [optional] 
**sessionId** | **String** | 会话ID | [optional] 
**articleId** | **String** | 文章ID（某些事件类型必需） | [optional] 
**eventType** | **String** | 事件类型 | 
**eventData** | [**Object**](.md) | 事件相关数据 | [optional] 
**ipAddress** | **String** | IP地址 | [optional] 
**userAgent** | **String** | 用户代理 | [optional] 
**regionCode** | **String** | 地区代码 | [optional] 
**languageCode** | **String** | 语言代码 | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


