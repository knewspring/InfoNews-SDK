
# UserEventRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**eventType** | [**inline**](#EventType) | 事件类型 | 
**userId** | [**java.util.UUID**](java.util.UUID.md) | 用户ID（可选，匿名用户不提供） |  [optional]
**sessionId** | **kotlin.String** | 会话ID |  [optional]
**articleId** | [**java.util.UUID**](java.util.UUID.md) | 文章ID（某些事件类型必需） |  [optional]
**eventData** | [**kotlin.Any**](.md) | 事件相关数据 |  [optional]
**ipAddress** | **kotlin.String** | IP地址 |  [optional]
**userAgent** | **kotlin.String** | 用户代理 |  [optional]
**regionCode** | **kotlin.String** | 地区代码 |  [optional]
**languageCode** | **kotlin.String** | 语言代码 |  [optional]


<a id="EventType"></a>
## Enum: event_type
Name | Value
---- | -----
eventType | view, click, like, share, bookmark, follow, block, search



