from fastapi import FastAPI
import uvicorn

app = FastAPI()


def main():
    return {"message": "Hola mundo"}


if __name__ == "__main__":
    uvicorn.run("main:app", port=2292, reload=True)
