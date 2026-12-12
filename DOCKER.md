# Docker Instructions — horse-api-bna0p

## Overview

A FastAPI HTTP API service running on Python 3 with Uvicorn as the ASGI server.

- **Service name:** `horse-api-bna0p`
- **Port:** `8000` (HTTP)
- **Health check:** `GET /` → `200 OK`
- **VERSION file:** `/app/VERSION` (contains the build timestamp in ISO 8601 format)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-bna0p .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-bna0p
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Inspect VERSION file

```bash
docker run --rm horse-api-bna0p cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application. Additional configuration can be injected at runtime via `-e` flags or an ECS task definition.

---

## Security Notes

- The container runs as a non-root user (`appuser`).
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
