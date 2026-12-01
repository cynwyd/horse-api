# Docker Instructions — horse-api-envyx

## Overview

A FastAPI-based HTTP API service running on Uvicorn, bound to `0.0.0.0:8000`.

- **Service name:** `horse-api-envyx`
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language:** Python 3.9
- **Framework:** FastAPI `0.111.0` / Uvicorn `0.30.1`
- **Exposed port:** `8000` (HTTP)
- **Health check:** `GET /` → `200 OK`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-envyx .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-envyx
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

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-envyx cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application. The following can be overridden at runtime if needed:

| Variable | Description | Default |
|---|---|---|
| *(none required)* | — | — |

For secret management in production deployments:
- **ECS:** Use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) in the task definition.
- **EKS:** Use [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) via Kubernetes secrets.

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- Uvicorn is bound to `0.0.0.0` to accept connections from outside the container.
- No database or external service dependencies are required.
