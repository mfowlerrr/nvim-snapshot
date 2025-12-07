from fastapi import FastAPI

app = FastAPI(title="Test")


@app.get("/")
def hello(name: str):
    print(f"Hello {name}")


def add(x: int, b: int) -> int:
    return x + b
