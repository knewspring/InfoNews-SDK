# InfoNews.SDK.Model.UserPreferences

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **Guid** | 偏好设置ID | 
**UserId** | **Guid** | 用户ID | 
**PreferredLanguages** | **List&lt;string&gt;** | 首选语言列表（按优先级排序） | 
**TranslationMode** | **string** | 翻译模式 | 
**RegionCode** | **string** | 用户所在地区 | 
**Timezone** | **string** | 用户时区 | [optional] 
**QuietHoursStart** | **string** | 安静时段开始时间 | [optional] 
**QuietHoursEnd** | **string** | 安静时段结束时间 | [optional] 
**PushEnabled** | **bool** | 是否启用推送 | [optional] 
**PushChannels** | **List&lt;string&gt;** | 推送渠道 | [optional] 
**Interests** | **List&lt;string&gt;** | 用户兴趣标签 | [optional] 
**BlockedTopics** | **List&lt;string&gt;** | 屏蔽的主题 | [optional] 
**BlockedSources** | **List&lt;string&gt;** | 屏蔽的新闻源 | [optional] 
**CreatedAt** | **DateTime** | 创建时间 | [optional] 
**UpdatedAt** | **DateTime** | 更新时间 | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

