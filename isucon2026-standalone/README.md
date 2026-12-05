# docker-isucon/isucon2026-standalone

ISUCON2026の3リージョンのアプリケーション、PostgreSQL、Router、HAProxyをDockerを使わずUbuntu 24.04のOS上へ直接構築するためのプロビジョニングスクリプトです。公式Ansibleを利用し、全言語環境を導入します。

## Usage

Ubuntu 24.04環境でrootとして実行します。既存環境のパッケージやサービスを変更するため、専用のVMまたはインスタンスで実行してください。

```sh
sudo ./provision.sh
sudo -i -u isucon
```

ブラウザでは `http://app.${サーバのIP}.nip.io:18090/` へアクセスできます。

## Bench

```sh
sudo -i -u isucon
./bench -target http://127.0.0.1:18090
```

動作確認用に負荷を下げる場合:

```sh
./bench -target http://127.0.0.1:18090 -duration 25s -users 1
```

結果をJSONファイルへ保存する場合:

```sh
./bench -target http://127.0.0.1:18090 > result.json
```

初期データは開発用の `small` のため、`-scale` は変更しません。

## 本来の設定と異なるところ

* 競技時のapp3台、DB1台、Router1台を単一サーバへ集約しています
* 初期データは開発用の `small` です。競技時の `large` はDBだけで約18GBあります
* 地域間の通信遅延や帯域制限は競技環境どおりには再現されません
* Routerの待受ポートはHTTP `18090` で、HTTPSは無効です。外部へ公開する場合は接続元を制限してください

## Related

* [ISUCON2026 当日マニュアル](https://github.com/isucon/isucon2026/blob/main/docs/manual.md)
* [ISUCON2026 リポジトリ](https://github.com/isucon/isucon2026)
* [matsuu/cloud-init-isucon/isucon2026-standalone](https://github.com/matsuu/cloud-init-isucon/tree/main/isucon2026-standalone)
