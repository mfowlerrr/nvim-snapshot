from fastapi import FastAPI

app = FastAPI(title="Test")


@app.get("/")
def hello():
    print("Hello")
