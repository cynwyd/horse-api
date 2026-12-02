# Docker Instructions — horse-api-m3fcj

## Overview

A lightweight FastAPI HTTP API service running on Python 3 with uvicorn.
The service exposes a single `GET /` endpoint returning a health/status JSON response.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-m3fcj .
```

## Run

```bash
docker run -p 8000:8000 horse-api-m3fcj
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

No environment variables are required to start this application.

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp.

## Security Notes

- The application runs as a non-root user (`appuser`).
- For production deployments, manage secrets using:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
