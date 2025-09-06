import React from 'react';
import clsx from 'clsx';
import styles from './HomepageFeatures.module.css';

const FeatureList = [
  {
    title: '多平台支持',
    Svg: require('@site/static/img/undraw_docusaurus_mountain.svg').default,
    description: (
      <>
        支持 iOS、Android、Flutter、Web 和 .NET 平台，
        为开发者提供统一的 API 接口和一致的开发体验。
      </>
    ),
  },
  {
    title: '功能丰富',
    Svg: require('@site/static/img/undraw_docusaurus_tree.svg').default,
    description: (
      <>
        提供新闻管理、搜索、翻译、用户偏好等完整功能，
        支持离线缓存、实时推送、车机集成等高级特性。
      </>
    ),
  },
  {
    title: '易于集成',
    Svg: require('@site/static/img/undraw_docusaurus_react.svg').default,
    description: (
      <>
        通过包管理器一键安装，提供详细的文档和示例，
        支持自动代码生成，让集成变得简单快捷。
      </>
    ),
  },
];

const PlatformList = [
  {
    title: 'iOS SDK',
    description: '基于 Swift 5 和 Combine 的 iOS SDK',
    link: '/docs/sdk/ios-sdk',
    icon: '🍎',
  },
  {
    title: 'Android SDK',
    description: '基于 Kotlin 的 Android SDK',
    link: '/docs/sdk/android-sdk',
    icon: '🤖',
  },
  {
    title: 'Flutter SDK',
    description: '基于 Dart 的跨平台 SDK',
    link: '/docs/sdk/flutter-sdk',
    icon: '🎯',
  },
  {
    title: 'TypeScript SDK',
    description: '基于 TypeScript 的 Web/Node.js SDK',
    link: '/docs/sdk/typescript-sdk',
    icon: '🌐',
  },
  {
    title: '.NET SDK',
    description: '基于 C# 的 .NET SDK',
    link: '/docs/sdk/dotnet-sdk',
    icon: '🔷',
  },
];

function Feature({Svg, title, description}) {
  return (
    <div className={clsx('col col--4')}>
      <div className="text--center">
        <Svg className={styles.featureSvg} role="img" />
      </div>
      <div className="text--center padding-horiz--md">
        <h3>{title}</h3>
        <p>{description}</p>
      </div>
    </div>
  );
}

function Platform({title, description, link, icon}) {
  return (
    <div className={clsx('col col--4')}>
      <div className={clsx('card', styles.platformCard)}>
        <div className="card__header">
          <h3 className={styles.platformTitle}>
            <span className={styles.platformIcon}>{icon}</span>
            {title}
          </h3>
        </div>
        <div className="card__body">
          <p>{description}</p>
        </div>
        <div className="card__footer">
          <Link
            className="button button--primary button--block"
            to={link}>
            查看文档
          </Link>
        </div>
      </div>
    </div>
  );
}

export default function HomepageFeatures() {
  return (
    <section className={styles.features}>
      <div className="container">
        <div className="row">
          <div className="col col--12">
            <h2 className="text--center margin-bottom--lg">核心特性</h2>
          </div>
        </div>
        <div className="row">
          {FeatureList.map((props, idx) => (
            <Feature key={idx} {...props} />
          ))}
        </div>
        
        <div className="row">
          <div className="col col--12">
            <h2 className="text--center margin-bottom--lg margin-top--xl">支持的平台</h2>
          </div>
        </div>
        <div className="row">
          {PlatformList.map((props, idx) => (
            <Platform key={idx} {...props} />
          ))}
        </div>
      </div>
    </section>
  );
}




