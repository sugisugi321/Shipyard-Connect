from fastapi import FastAPI

app = FastAPI(title="Shipyard Connect")


@app.get("/")
def root():
    return {"message": "Welcome to Shipyard Connect"}


@app.get("/health")
def health():
    return {"status": "healthy"}