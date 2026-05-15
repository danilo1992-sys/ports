from fastapi import FastAPI, HTTPException
from fastapi.responses import JSONResponse
import uvicorn
import pandas as pd

app = FastAPI()

CSV = "./service-names-port-numbers.csv"
df = pd.read_csv(CSV)
df.columns = df.columns.str.strip()


@app.get("/")
def root():
    return {
        "mensaje": "API de consulta de puertos",
        "uso": "/port/<número>",
        "ejemplo": "/port/443",
    }


@app.get("/port/{port}")
def main(port: str):
    if not port or not port.isdigit():
        raise HTTPException(status_code=400, detail="Número de puerto inválido")

    result = df[df["Port"] == port]

    if result.empty:
        raise HTTPException(status_code=404, detail="Puerto no encontrado")

    services = result.fillna("").to_dict(orient="records")

    return JSONResponse(
        content={
            "port": int(port),
            "services": [
                {"service": s["Service"], "protocol": s["Protocol"]} for s in services
            ],
        }
    )


if __name__ == "__main__":
    uvicorn.run("main:app", port=2292, reload=True)
