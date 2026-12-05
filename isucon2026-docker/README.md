# docker-isucon/isucon2026-docker

ISUCON2026の公式Docker Compose環境を単一サーバで構築し、ベンチマーカーをコンテナから実行するための設定です。ホストにはDocker、Docker Compose、git、makeだけを使用します。

## Usage

```sh
make setup
make up
```

`make setup` は公式リポジトリを `upstream/` にクローンし、Goのコンテナで初期データ `small` を生成します。`make up` はアプリケーションイメージを一度だけ並列ビルドしてから、全サービスを起動します。初期構築には時間がかかります。

ブラウザでは `http://app.127.0.0.1.nip.io:18090/` へアクセスできます。

## Bench

```sh
make bench
```

Routerとネットワーク名前空間を共有するため、対象は `http://127.0.0.1:8080` です。負荷や実行時間を変更する場合:

```sh
make bench BENCH_ARGS='-duration 25s -users 1'
```

結果JSONを保存する場合:

```sh
make bench > result.json
```

初期データは開発用の `small` のため、`-scale` は変更しません。

### 検証結果

Multipass上で `make setup` / `make up` / `make bench BENCH_ARGS='-duration 10s -users 1'` を実行し、`pass: true`、HTTP 200を確認しました。デフォルト負荷はCPU・メモリーが潤沢な環境で実行してください。

## Management

```sh
make logs    # ログを表示
make ps      # コンテナ状態を表示
make down    # コンテナを停止・削除
make clean   # upstreamディレクトリを削除
```

## 本来の設定と異なるところ

* 競技時の複数台構成を単一サーバへ集約しています
* 初期データは開発用の `small` です。競技時の `large` はDBだけで約18GBあります
* Routerの待受ポートはHTTP `18090` で、HTTPSは無効です

## Manual

* [ISUCON2026 当日マニュアル](https://github.com/isucon/isucon2026/blob/main/docs/manual.md)
* [ISUCON2026 リポジトリ](https://github.com/isucon/isucon2026)

## Related

* [ISUCON](https://isucon.net/)
* [matsuu/cloud-init-isucon/isucon2026-docker](https://github.com/matsuu/cloud-init-isucon/tree/main/isucon2026-docker)
