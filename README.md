# Next.js × Laravel on Docker

Auth0によるログインフロー確認のための、ローカル開発用デモ環境  

```  
構成：Next.js（Auth0公式サンプルを使用）/ Laravel（標準ひな形）/ MySQL / Nginx  
自作部分：Docker Compose構成、各Dockerfile、nginx設定、Auth0連携の動作確認環境
```

## 環境
### ミドルウェア
- [Laravel](https://laravel.com/) ：10.x
- [PHP](https://www.php.net)：8.1
- [MySQL](https://www.mysql.com/jp/)：8.0.35
- [nginx](https://www.nginx.com/)：1.25
- [composer](https://getcomposer.org/)：2.6.5
- [Node.js](https://nodejs.org/en)：18.17
- npm：10.2.3

## セットアップ
※ `docker-compose.yml` や `.env.example` に記載されている DB 認証情報（`password` など）および Auth0 のサンプル値は、すべてローカル検証用のダミー値です。本番環境では必ず独自の安全な値に変更してください。

### 初期設定

```bash
# githubからcodeを取得
git clone git@github.com:s-nakazono/laravel-nextjs-auth0-docker.git

# プロジェクトに移動
cd laravel-nextjs-auth0-docker

# .envファイルの作成
cp api/.env.example api/.env
cp front/.env.example front/.env.local

# Auth0管理画面のApplication Settingsから取得
# front/.env.local
AUTH0_ISSUER_BASE_URL='https://YOUR_AUTH0_DOMAIN.auth0.com'
AUTH0_CLIENT_ID='YOUR_AUTH0_CLIENT_ID'
AUTH0_CLIENT_SECRET='YOUR_AUTH0_CLIENT_SECRET'

# dockerビルド&起動
docker compose up -d --build

# vendorファイルの取得
docker compose exec api bash -c "composer install"

# アプリケーションキーの生成
docker compose exec api bash -c "php artisan key:generate"

# マイグレーションの実行
docker compose exec api bash -c "php artisan migrate"

# マイグレーションの実行
docker compose exec api bash -c "php artisan db:seed"

# 権限変更（注：ローカル開発用）
docker compose exec api bash -c "chmod -R 775 storage/ bootstrap/cache/"  

# フロントエンド Next.js 依存関係のインストール
docker compose exec front sh -c "npm install"

# フロントエンドのビルド
## スタイルの修正をしない場合
docker compose exec front sh -c "npm run build"
## スタイルの修正をする場合（キャッシュが無効)
docker compose exec front sh -c "npm run dev"
```

開発用サーバーの停止は`control + c`

### 動作確認

#### API（Laravel）
http://localhost:80/

#### フロント（Next.js）
http://localhost:3000/


## コマンド

### ビルド&起動

```bash
docker compose up -d --build
```

### 停止

```bash
docker compose down
```

### 環境の削除

```bash
docker compose down --rmi all --volumes --remove-orphans
```

### ログ確認
```bash
docker compose logs
```

### コンテナログイン

```bash
# [コンテナ名] = compose.ymlに記載のサービス名
docker compose exec [コンテナ名] bash

# apiコンテナへのログイン
docker compose exec api bash
```

### MySQL 接続

```bash
docker compose exec db bash -c 'mysql -u${MYSQL_USER} -p${MYSQL_PASSWORD} ${MYSQL_DATABASE}'
```

### マイグレーションの実行

```bash
docker compose exec api bash -c 'php artisan migrate'
```

### マイグレーションファイルの作成
```bash
docker compose exec api bash -c 'php artisan make:migration file_name'
```

