// @ts-check
// Note: type annotations allow type checking and IDEs autocompletion

const lightCodeTheme = require('prism-react-renderer/themes/github');
const darkCodeTheme = require('prism-react-renderer/themes/dracula');

/** @type {import('@docusaurus/types').Config} */
const config = {
  title: 'InfoNews SDK',
  tagline: '多平台客户端 SDK 文档',
  favicon: 'img/favicon.ico',

  // Set the production url of your site here
  url: 'https://sdk.infonews.com',
  // Set the /<baseUrl>/ pathname under which your site is served
  baseUrl: '/',

  // GitHub pages deployment config.
  organizationName: 'infonity-ai',
  projectName: 'InfoNews-SDK',

  onBrokenLinks: 'throw',
  onBrokenMarkdownLinks: 'warn',

  // Even if you don't use internationalization, you can use this field to set
  // useful metadata like html lang. For example, if your site is Chinese, you
  // may want to replace "en" with "zh-Hans".
  i18n: {
    defaultLocale: 'zh-Hans',
    locales: ['zh-Hans', 'en'],
    localeConfigs: {
      zh-Hans: {
        label: '简体中文',
      },
      en: {
        label: 'English',
      },
    },
  },

  presets: [
    [
      'classic',
      /** @type {import('@docusaurus/preset-classic').Options} */
      ({
        docs: {
          sidebarPath: require.resolve('./sidebars.js'),
          editUrl: 'https://github.com/infonity-ai/InfoNews-SDK/tree/main/docs/',
          showLastUpdateTime: true,
          showLastUpdateAuthor: true,
        },
        blog: {
          showReadingTime: true,
          editUrl: 'https://github.com/infonity-ai/InfoNews-SDK/tree/main/docs/',
        },
        theme: {
          customCss: require.resolve('./src/css/custom.css'),
        },
      }),
    ],
  ],

  themeConfig:
    /** @type {import('@docusaurus/preset-classic').ThemeConfig} */
    ({
      // Replace with your project's social card
      image: 'img/infonews-sdk-social-card.jpg',
      navbar: {
        title: 'InfoNews SDK',
        logo: {
          alt: 'InfoNews SDK Logo',
          src: 'img/logo.svg',
        },
        items: [
          {
            type: 'docSidebar',
            sidebarId: 'tutorialSidebar',
            position: 'left',
            label: '文档',
          },
          {
            type: 'dropdown',
            label: 'SDK',
            position: 'left',
            items: [
              {
                label: 'iOS (Swift)',
                href: '/docs/sdk/ios-sdk',
              },
              {
                label: 'Android (Kotlin)',
                href: '/docs/sdk/android-sdk',
              },
              {
                label: 'Flutter (Dart)',
                href: '/docs/sdk/flutter-sdk',
              },
              {
                label: 'TypeScript',
                href: '/docs/sdk/typescript-sdk',
              },
              {
                label: '.NET (C#)',
                href: '/docs/sdk/dotnet-sdk',
              },
            ],
          },
          {
            type: 'dropdown',
            label: '示例',
            position: 'left',
            items: [
              {
                label: 'iOS 示例',
                href: 'https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/ios-example',
              },
              {
                label: 'Android 示例',
                href: 'https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/android-example',
              },
              {
                label: 'Flutter 示例',
                href: 'https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/flutter-example',
              },
              {
                label: 'Web 示例',
                href: 'https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/web-example',
              },
              {
                label: '.NET 示例',
                href: 'https://github.com/infonity-ai/InfoNews-SDK/tree/main/examples/dotnet-example',
              },
            ],
          },
          {
            type: 'dropdown',
            label: '资源',
            position: 'left',
            items: [
              {
                label: 'API 文档',
                href: 'https://docs.infonews.com/docs/api/openapi',
              },
              {
                label: '系统架构',
                href: 'https://docs.infonews.com/docs/architecture/overview',
              },
              {
                label: '开发者控制台',
                href: 'https://console.infonews.com',
              },
            ],
          },
          {
            href: 'https://github.com/infonity-ai/InfoNews-SDK',
            label: 'GitHub',
            position: 'right',
          },
          {
            type: 'localeDropdown',
            position: 'right',
          },
        ],
      },
      footer: {
        style: 'dark',
        links: [
          {
            title: '文档',
            items: [
              {
                label: '快速开始',
                to: '/docs/intro',
              },
              {
                label: 'SDK 概览',
                to: '/docs/sdk/sdk-overview',
              },
              {
                label: 'API 参考',
                to: '/docs/api-reference',
              },
            ],
          },
          {
            title: 'SDK',
            items: [
              {
                label: 'iOS SDK',
                to: '/docs/sdk/ios-sdk',
              },
              {
                label: 'Android SDK',
                to: '/docs/sdk/android-sdk',
              },
              {
                label: 'Flutter SDK',
                to: '/docs/sdk/flutter-sdk',
              },
              {
                label: 'TypeScript SDK',
                to: '/docs/sdk/typescript-sdk',
              },
              {
                label: '.NET SDK',
                to: '/docs/sdk/dotnet-sdk',
              },
            ],
          },
          {
            title: '社区',
            items: [
              {
                label: 'GitHub',
                href: 'https://github.com/infonity-ai/InfoNews-SDK',
              },
              {
                label: '问题反馈',
                href: 'https://github.com/infonity-ai/InfoNews-SDK/issues',
              },
              {
                label: '讨论区',
                href: 'https://github.com/infonity-ai/InfoNews-SDK/discussions',
              },
            ],
          },
          {
            title: '相关项目',
            items: [
              {
                label: 'InfoNews API',
                href: 'https://github.com/infonity-ai/InfoNews-API',
              },
              {
                label: 'InfoNews Data',
                href: 'https://github.com/infonity-ai/InfoNews-data',
              },
              {
                label: 'InfoNews SaaS',
                href: 'https://github.com/infonity-ai/InfoNews-SaaS',
              },
            ],
          },
        ],
        copyright: `Copyright © ${new Date().getFullYear()} InfoNews SDK. Built with Docusaurus.`,
      },
      prism: {
        theme: lightCodeTheme,
        darkTheme: darkCodeTheme,
        additionalLanguages: ['swift', 'kotlin', 'dart', 'csharp'],
      },
      algolia: {
        // The application ID provided by Algolia
        appId: 'YOUR_APP_ID',
        // Public API key: it is safe to commit it
        apiKey: 'YOUR_SEARCH_API_KEY',
        indexName: 'infonews-sdk',
        // Optional: see doc section below
        contextualSearch: true,
        // Optional: Specify domains where the navigation should occur through window.location instead on history.push. Useful when our Algolia config crawls multiple documentation sites and we want to navigate with window.location.href to them.
        externalUrlRegex: 'external\\.com|domain\\.com',
        // Optional: Replace parts of the item URLs from Algolia. Useful when using the same search index for multiple deployments using a different baseUrl. You can use regexp or string in the `from` param. For example: localhost:3000 vs myCompany.com/docs
        replaceSearchResultPathname: {
          from: '/docs/', // or as RegExp: /\/docs\//
          to: '/',
        },
        // Optional: Algolia search parameters
        searchParameters: {},
        // Optional: path for search page that enabled by default (`false` to disable it)
        searchPagePath: 'search',
      },
    }),

  plugins: [
    [
      '@docusaurus/plugin-content-docs',
      {
        id: 'api-reference',
        path: 'api-reference',
        routeBasePath: 'api-reference',
        sidebarPath: require.resolve('./api-reference-sidebars.js'),
        editUrl: 'https://github.com/infonity-ai/InfoNews-SDK/tree/main/docs/',
      },
    ],
  ],
};

module.exports = config;




