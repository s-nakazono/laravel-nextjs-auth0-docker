FROM php:8.1-fpm-bookworm

##
# デフォルトは'SHELL ["/bin/sh", "-c"]'
# -o オプションはオプションを設定するためのオプション。
# -e オプションを定義しておくと、そのシェルスクリプト内で何らかのエラーが発生した時点で、それ以降の処理を中断できる。
# -u オプションを定義しておくと、未定義の変数に対して読み込み等を行おうとした際にエラーとなる。
# -x オプションを定義しておくと、実行したコマンドを全て標準エラー出力に出してくれる。
##
SHELL ["/bin/bash", "-oeux", "pipefail", "-c"]

##
# 環境変数の設定
##
ENV COMPOSER_ALLOW_SUPERUSER=1 \
  COMPOSER_HOME=/composer

##
# Composerのインストール
##
COPY --from=composer:2.6.5 /usr/bin/composer /usr/bin/composer


##
# Laravelのインストールに必要なパッケージをインストール
##
RUN apt-get update && \
  apt-get -y install git unzip libzip-dev libicu-dev libonig-dev libpng-dev && \
  apt-get clean && \
  rm -rf /var/lib/apt/lists/* && \
  docker-php-ext-install intl pdo_mysql zip bcmath gd

WORKDIR /app

# # storageとbootstrapディレクトリの権限変更
# RUN chmod -R 777 storage/ bootstrap/cache/
