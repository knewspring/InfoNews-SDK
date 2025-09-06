
# UserPreferencesUpdate

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**preferredLanguages** | **kotlin.collections.List&lt;kotlin.String&gt;** | 首选语言列表 |  [optional]
**translationMode** | [**inline**](#TranslationMode) | 翻译模式 |  [optional]
**regionCode** | **kotlin.String** | 用户所在地区 |  [optional]
**timezone** | **kotlin.String** | 用户时区 |  [optional]
**quietHoursStart** | **kotlin.String** | 安静时段开始时间 |  [optional]
**quietHoursEnd** | **kotlin.String** | 安静时段结束时间 |  [optional]
**pushEnabled** | **kotlin.Boolean** | 是否启用推送 |  [optional]
**pushChannels** | **kotlin.collections.List&lt;kotlin.String&gt;** | 推送渠道 |  [optional]
**interests** | **kotlin.collections.List&lt;kotlin.String&gt;** | 用户兴趣标签 |  [optional]
**blockedTopics** | **kotlin.collections.List&lt;kotlin.String&gt;** | 屏蔽的主题 |  [optional]
**blockedSources** | **kotlin.collections.List&lt;kotlin.String&gt;** | 屏蔽的新闻源 |  [optional]


<a id="TranslationMode"></a>
## Enum: translation_mode
Name | Value
---- | -----
translationMode | original_only, translated_only, best_available, side_by_side



