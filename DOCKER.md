# Docker Instructions — horse-api-aekxf

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn. Exposes a single `GET /` health endpoint.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-aekxf .
```

## Run

```bash
docker run -p 8000:8000 horse-api-aekxf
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

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application served by uvicorn |

## Environment Variables

No environment variables are required for this application to start.

## VERSION File

The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp.

## Security Notes

- The application runs as a non-root user (`appuser`).
- For secret management in production, use:
  - **ECS**: [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
