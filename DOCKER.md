# Docker Instructions — horse-api-twlaw

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn as the ASGI server.
The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp (UTC).

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-twlaw .
```

## Run

```bash
docker run -p 8000:8000 horse-api-twlaw
```

The API will be available at: http://localhost:8000

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Verify VERSION File

```bash
docker run --rm horse-api-twlaw cat /app/VERSION
```

## Environment Variables

No environment variables are required for this application.

## Port

| Port | Protocol | Description          |
|------|----------|----------------------|
| 8000 | HTTP     | FastAPI / Uvicorn    |

## Security Notes

- The application runs as a non-root user (`appuser`).
- No secrets or credentials are required.
- For production deployments on ECS or EKS, manage any future secrets using:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
