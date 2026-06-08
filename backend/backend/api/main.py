from fastapi import FastAPI

app = FastAPI(
    title="DENSO ROM Studio V2",
    version="2.0.0"
)

@app.get("/")
def root():
    return {
        "application":"DENSO-ROM-Studio-V2",
        "status":"running"
    }

@app.get("/health")
def health():
    return {
        "status":"ok"
    }
