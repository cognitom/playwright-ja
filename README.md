# playwright-ja

日本語フォント入りの Playwright のイメージ。`mcr.microsoft.com/playwright` に Noto Sans CJK を足し、`lang=ja` の sans-serif を Noto Sans CJK JP にしてある。欧文用に Roboto（400・500・600）と Roboto Mono（400）も入れてある（google/fonts の可変フォント。ライセンスの OFL はフォントと同じ場所にある）。`playwright` と `@playwright/test` をグローバルに入れてある。

## 使い方

```yaml
services:
  browser:
    image: ghcr.io/cognitom/playwright-ja:1.66.0
    working_dir: /repo
    volumes:
      - .:/repo
    command: sleep infinity
```

`NODE_PATH=/usr/local/lib/node_modules` を設定してあるので、スクリプトの `require('playwright')` がそのまま通る。テストは `playwright test` で回す。

## 版を上げる

`Dockerfile` の `ARG PLAYWRIGHT_VERSION` を書き換える。main に push すると、その版と `latest` のタグで公開される。

最初の公開のあと、[パッケージの設定](https://github.com/users/cognitom/packages/container/playwright-ja/settings) で Public にする。
