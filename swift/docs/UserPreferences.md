# UserPreferences

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **UUID** | 偏好设置ID | 
**userId** | **UUID** | 用户ID | 
**preferredLanguages** | **[String]** | 首选语言列表（按优先级排序） | 
**translationMode** | **String** | 翻译模式 | 
**regionCode** | **String** | 用户所在地区 | 
**timezone** | **String** | 用户时区 | [optional] 
**quietHoursStart** | **String** | 安静时段开始时间 | [optional] 
**quietHoursEnd** | **String** | 安静时段结束时间 | [optional] 
**pushEnabled** | **Bool** | 是否启用推送 | [optional] 
**pushChannels** | **[String]** | 推送渠道 | [optional] 
**interests** | **[String]** | 用户兴趣标签 | [optional] 
**blockedTopics** | **[String]** | 屏蔽的主题 | [optional] 
**blockedSources** | **[String]** | 屏蔽的新闻源 | [optional] 
**createdAt** | **Date** | 创建时间 | [optional] 
**updatedAt** | **Date** | 更新时间 | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


