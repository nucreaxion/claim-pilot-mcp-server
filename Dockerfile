FROM python:3.11-slim
WORKDIR /app
COPY pyproject.toml README.md /app/
COPY src /app/src
RUN pip install --no-cache-dir .
CMD ["uvicorn", "claim_pilot_mcp_server.http_api:app", "--host", "0.0.0.0", "--port", "8001"]
