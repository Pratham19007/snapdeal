from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware

from .queries import ANALYTICS_SLUGS, run_analytics, run_overview

app = FastAPI(
    title="Snapdeal Marketplace Analytics API",
    description="Backend for PM dashboard — SQLite analytics",
    version="1.0.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:5173",
        "http://127.0.0.1:5173",
        "http://localhost:4173",
        "http://127.0.0.1:4173",
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/api/health")
def health():
    return {"status": "ok", "service": "snapdeal-analytics-api"}


@app.get("/api/overview")
def overview():
    try:
        return {"data": run_overview()}
    except FileNotFoundError as e:
        raise HTTPException(status_code=503, detail=str(e)) from e


@app.get("/api/analytics")
def list_analytics():
    return {
        "reports": [
            {"slug": slug, "file": fname}
            for slug, fname in ANALYTICS_SLUGS.items()
        ]
    }


@app.get("/api/analytics/{slug}")
def analytics(slug: str):
    if slug not in ANALYTICS_SLUGS:
        raise HTTPException(status_code=404, detail=f"Unknown report: {slug}")
    try:
        data = run_analytics(slug)
        return {"slug": slug, "rows": len(data), "data": data}
    except FileNotFoundError as e:
        raise HTTPException(status_code=503, detail=str(e)) from e
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e)) from e
