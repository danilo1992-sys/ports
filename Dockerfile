FROM python:3.14-slim

WORKDIR /app

COPY pyproject.toml uv.lock ./
COPY service-names-port-numbers.csv main.py ./

RUN pip install --no-cache-dir .

EXPOSE 2292

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "2292"]
