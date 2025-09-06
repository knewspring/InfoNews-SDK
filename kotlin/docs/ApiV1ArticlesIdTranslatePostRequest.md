
# ApiV1ArticlesIdTranslatePostRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**targetLanguage** | **kotlin.String** | 目标语言代码 | 
**translationMode** | [**inline**](#TranslationMode) | 翻译模式 |  [optional]
**qualityPreference** | [**inline**](#QualityPreference) | 质量偏好 |  [optional]


<a id="TranslationMode"></a>
## Enum: translation_mode
Name | Value
---- | -----
translationMode | title_only, content_only, full


<a id="QualityPreference"></a>
## Enum: quality_preference
Name | Value
---- | -----
qualityPreference | fast, balanced, high



