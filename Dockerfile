FROM python:3.13-slim

# uv を公式のイメージから入れる（手元と同じ版に固定する）
COPY --from=ghcr.io/astral-sh/uv:0.13.13 /uv /uvx /bin/

ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    UV_PYTHON_DOWNLOADS=never

WORKDIR /app

# 依存するライブラリだけを先に入れる（コードだけを変えたときは、この層を再利用する）
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev --no-install-project

# プロジェクトのコードを入れる
COPY README.md ./
COPY src ./src
RUN uv sync --locked --no-dev --no-editable

ENV PATH="/app/.venv/bin:$PATH"

# 管理者の権限で動かさない
RUN useradd --create-home appuser
USER appuser

# Cloud Run は待ち受けるポートを PORT で渡す。手元では 8080 を使う
CMD ["sh", "-c", "exec uvicorn kikenbutsu_z4_rag.main:app --host 0.0.0.0 --port ${PORT:-8080}"]
