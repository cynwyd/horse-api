# horse-api-39fw4 — Docker Instructions

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn. The service exposes a single `GET /` endpoint returning a health/status response.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-39fw4 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-39fw4
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Health Check

```
GET http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Port

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI / uvicorn server |

## Environment Variables

No environment variables are required to run this application.

## VERSION File

The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp.

## Security Notes

- The container runs as a non-root user (`appuser`).
- For production deployments, manage any secrets using:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
