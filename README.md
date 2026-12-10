# kikenbutsu-z4-rag

[![Tests](https://github.com/capri7/kikenbutsu-z4-rag/actions/workflows/test.yml/badge.svg)](https://github.com/capri7/kikenbutsu-z4-rag/actions/workflows/test.yml)

法令の条文を根拠に答える検索・回答 API（FastAPI / pgvector）。

危険物取扱者乙種第4類の試験対策サービス [kikenbutsu-z4.com](https://kikenbutsu-z4.com) に関係する法令（消防法、危険物の規制に関する政令、危険物の規制に関する規則）を対象にする。

## 公開している API

- API の画面：https://kikenbutsu-z4-rag.onrender.com/docs
- 稼働の確認：https://kikenbutsu-z4-rag.onrender.com/health

Render の無料のプランで公開している。15分間アクセスがないと停止するため、停止の後に最初に開いたときは、表示まで1分ほどかかる。

## 状態

開発中。現在あるのは、稼働の確認（`GET /health`）だけである。

## 動かし方

[uv](https://docs.astral.sh/uv/) が必要。

```bash
# 依存するライブラリを入れる
uv sync

# 開発用のサーバーを起動する（http://127.0.0.1:8000/docs で API の画面が開く）
uv run fastapi dev src/kikenbutsu_z4_rag/main.py

# テスト
uv run pytest

# コードの書き方の検査
uv run ruff check
```

### Docker で動かす

本番（Render）と同じイメージで動かす。待ち受けるポートは、環境変数 `PORT` で変えられる（指定しない場合は 8080）。

```bash
docker build -t kikenbutsu-z4-rag .
docker run --rm -p 8080:8080 kikenbutsu-z4-rag
# http://127.0.0.1:8080/docs で API の画面が開く
```

## ドキュメント

- [Design Doc](docs/design-doc.md)：目的、構成、設計判断、精度の測り方、テストの計画
