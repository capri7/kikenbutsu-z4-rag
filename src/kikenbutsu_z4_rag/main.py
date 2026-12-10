from fastapi import FastAPI
from fastapi.responses import RedirectResponse
from pydantic import BaseModel

app = FastAPI(
    title="kikenbutsu-z4-rag",
    description="法令の条文を根拠に答える検索・回答 API",
    version="0.1.0",
)


class HealthResponse(BaseModel):
    """稼働の確認の応答。"""

    status: str


@app.get("/", include_in_schema=False)
def root() -> RedirectResponse:
    """API の画面（/docs）に移る。"""
    return RedirectResponse(url="/docs")


@app.get("/health", summary="稼働の確認", tags=["運用"])
def health() -> HealthResponse:
    """API が動いていることを確かめる。"""
    return HealthResponse(status="ok")
