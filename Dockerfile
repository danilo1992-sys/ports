FROM python:3.14-slim

WORKDIR /app

# 1. Instalar uv directamente desde su instalador oficial para aprovechar el uv.lock
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# 2. Copiar los archivos de configuración de dependencias
COPY pyproject.toml uv.lock ./

# 3. Instalar las dependencias del proyecto usando uv (mucho más rápido que pip)
RUN uv pip install --system --no-cache -r pyproject.toml

# 4. Copiar el resto del código y archivos necesarios
COPY service-names-port-numbers.csv main.py ./

# Render ignorará EXPOSE y usará la variable $PORT de entorno, 
# pero se suele dejar el 8000 por buena práctica o se puede omitir.
EXPOSE 8000

# 5. Modificar el comando para que escuche dinámicamente el puerto de Render
CMD ["sh", "-c", "uvicorn main:app --host 0.0.0.0 --port ${PORT:-8000}"]
