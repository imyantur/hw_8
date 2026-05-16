import random
import time

from fastapi import FastAPI
from prometheus_client import Histogram, make_asgi_app

LATENCY = Histogram(
    "request_latency_seconds",
    "Request latency",
    buckets=(0.05, 0.1, 0.25, 0.5, 0.75, 1.0, 2.0, 5.0),
)

app = FastAPI(title="HW8 ML Service")
app.mount("/metrics", make_asgi_app())


@app.get("/health")
def health():
    return {"status": "ok"}


@app.get("/predict")
def predict(slow: bool = False):
    """Имитация инференса."""
    start = time.time()
    if slow:
        time.sleep(2.0)
    else:
        time.sleep(random.uniform(0.05, 0.35))
    LATENCY.observe(time.time() - start)
    return {"status": "ok", "slow": slow}
