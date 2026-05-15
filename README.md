# Ports API

API REST para consultar información de puertos de red basada en el registro oficial de [IANA Service Name and Transport Protocol Port Number](https://www.iana.org/assignments/service-names-port-numbers/service-names-port-numbers.xhtml).

Construida con **FastAPI** y **Pandas**.

## Endpoints

### `GET /`

Información básica de la API.

### `GET /port/{numero}`

Obtiene los servicios asociados a un número de puerto.

**Ejemplo:**

```bash
curl http://localhost:2292/port/443
```

**Respuesta:**

```json
{
  "port": 443,
  "services": [
    { "service": "https", "protocol": "tcp" },
    { "service": "https", "protocol": "udp" }
  ]
}
```

## Ejecución local

```bash
uv run python main.py
```

La API se levanta en `http://localhost:2292`.

## Docker

```bash
docker build -t ports-api .
docker run -p 8000:8000 ports-api
```

## Despliegue

La API está preparada para desplegarse en **Render** usando `uvicorn` con puerto dinámico vía la variable de entorno `$PORT`.
