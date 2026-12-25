# syntax=docker/dockerfile:1
# Playwright の版はここだけで決める (イメージのタグもここから取る)
ARG PLAYWRIGHT_VERSION=1.66.1

FROM mcr.microsoft.com/playwright:v${PLAYWRIGHT_VERSION}-noble
ARG PLAYWRIGHT_VERSION

RUN apt-get update \
 && apt-get install -y --no-install-recommends fonts-noto-cjk \
 && rm -rf /var/lib/apt/lists/*

# Roboto (400・500・600) と Roboto Mono (400)。Ubuntu の fonts-roboto には 600 がなく、
# Roboto Mono のパッケージもないので、google/fonts の可変フォントを固定したコミットから入れる
ARG GOOGLE_FONTS=https://raw.githubusercontent.com/google/fonts/1179807583d55291a13604e30b6affd988d08bb4/ofl
ADD --chmod=644 --checksum=sha256:d7598e12c5dbef095ff8272cfc55da0250bd07fbdecbac8a530b9b277872a134 \
    ${GOOGLE_FONTS}/roboto/Roboto%5Bwdth,wght%5D.ttf /usr/share/fonts/truetype/roboto/Roboto[wdth,wght].ttf
ADD --chmod=644 --checksum=sha256:061402327a96aadb0bfb694a960ed289ecd38d383e396243831ab81feb109c41 \
    ${GOOGLE_FONTS}/roboto/OFL.txt /usr/share/fonts/truetype/roboto/OFL.txt
ADD --chmod=644 --checksum=sha256:66a80e79d17e4c7cabd162e2916578a4cc08fd19eef6e2a643305eae9c567b2b \
    ${GOOGLE_FONTS}/robotomono/RobotoMono%5Bwght%5D.ttf /usr/share/fonts/truetype/roboto-mono/RobotoMono[wght].ttf
ADD --chmod=644 --checksum=sha256:50ab8dd54680d3473f649c9db86fece88434d097c7834475c1c72d2f8c429215 \
    ${GOOGLE_FONTS}/robotomono/OFL.txt /usr/share/fonts/truetype/roboto-mono/OFL.txt

COPY fonts.conf /etc/fonts/local.conf
# ADD --chmod は親ディレクトリにも 644 を付けてしまい、root 以外から中を読めないので直す
RUN chmod 755 /usr/share/fonts/truetype/roboto /usr/share/fonts/truetype/roboto-mono \
 && chmod 644 /usr/share/fonts/truetype/roboto/* /usr/share/fonts/truetype/roboto-mono/* \
 && fc-cache -f

RUN npm install -g --no-audit --no-fund \
      playwright@${PLAYWRIGHT_VERSION} \
      @playwright/test@${PLAYWRIGHT_VERSION} \
 && npm cache clean --force

ENV NODE_PATH=/usr/local/lib/node_modules
# ベースイメージが Node.js の置き場所を変えたら、ここでビルドを落とす
RUN node -e "require('playwright'); require('@playwright/test')"

LABEL org.opencontainers.image.source=https://github.com/cognitom/playwright-ja
