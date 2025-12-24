from fastapi import FastAPI

app = FastAPI(title="FastAPI on Azure")

@app.get("/")
def root():
    return {"message": "Hello from FastAPI on Azure!"}

@app.get("/health")
def health():
    return {"status": "ok"}
