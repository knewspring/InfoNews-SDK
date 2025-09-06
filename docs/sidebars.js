/**
 * Creating a sidebar enables you to:
 - create an ordered group of docs
 - render a sidebar for each doc of that group
 - provide next/previous navigation

 The sidebars can be generated from the filesystem, or explicitly defined here.

 Create as many sidebars as you want.
 */

// @ts-check

/** @type {import('@docusaurus/plugin-content-docs').SidebarsConfig} */
const sidebars = {
  // By default, Docusaurus generates a sidebar from the docs folder structure
  tutorialSidebar: [
    {
      type: 'doc',
      id: 'intro',
      label: '快速开始',
    },
    {
      type: 'category',
      label: 'SDK 概览',
      items: [
        'sdk/sdk-overview',
        'sdk/installation',
        'sdk/configuration',
        'sdk/authentication',
      ],
    },
    {
      type: 'category',
      label: '平台 SDK',
      items: [
        {
          type: 'category',
          label: 'iOS (Swift)',
          items: [
            'sdk/ios-sdk',
            'sdk/ios-examples',
            'sdk/ios-best-practices',
          ],
        },
        {
          type: 'category',
          label: 'Android (Kotlin)',
          items: [
            'sdk/android-sdk',
            'sdk/android-examples',
            'sdk/android-best-practices',
          ],
        },
        {
          type: 'category',
          label: 'Flutter (Dart)',
          items: [
            'sdk/flutter-sdk',
            'sdk/flutter-examples',
            'sdk/flutter-best-practices',
          ],
        },
        {
          type: 'category',
          label: 'TypeScript',
          items: [
            'sdk/typescript-sdk',
            'sdk/typescript-examples',
            'sdk/typescript-best-practices',
          ],
        },
        {
          type: 'category',
          label: '.NET (C#)',
          items: [
            'sdk/dotnet-sdk',
            'sdk/dotnet-examples',
            'sdk/dotnet-best-practices',
          ],
        },
      ],
    },
    {
      type: 'category',
      label: '功能指南',
      items: [
        'guides/news-management',
        'guides/search-features',
        'guides/translation',
        'guides/user-preferences',
        'guides/error-handling',
        'guides/caching',
        'guides/offline-support',
      ],
    },
    {
      type: 'category',
      label: '高级功能',
      items: [
        'advanced/mobile-optimization',
        'advanced/automotive-integration',
        'advanced/security',
        'advanced/performance',
        'advanced/monitoring',
      ],
    },
    {
      type: 'category',
      label: '示例项目',
      items: [
        'examples/overview',
        'examples/ios-example',
        'examples/android-example',
        'examples/flutter-example',
        'examples/web-example',
        'examples/dotnet-example',
      ],
    },
    {
      type: 'category',
      label: '最佳实践',
      items: [
        'best-practices/architecture',
        'best-practices/performance',
        'best-practices/security',
        'best-practices/testing',
        'best-practices/deployment',
      ],
    },
    {
      type: 'category',
      label: '故障排除',
      items: [
        'troubleshooting/common-issues',
        'troubleshooting/debugging',
        'troubleshooting/performance-issues',
        'troubleshooting/network-issues',
      ],
    },
    {
      type: 'category',
      label: '迁移指南',
      items: [
        'migration/overview',
        'migration/version-upgrades',
        'migration/platform-migration',
        'migration/api-changes',
      ],
    },
    {
      type: 'category',
      label: '贡献指南',
      items: [
        'contributing/overview',
        'contributing/development-setup',
        'contributing/coding-standards',
        'contributing/testing',
        'contributing/documentation',
        'contributing/release-process',
      ],
    },
  ],
};

module.exports = sidebars;




