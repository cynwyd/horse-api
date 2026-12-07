# Docker Instructions — horse-api-9fjmw

## Overview

A minimal FastAPI REST API served by uvicorn, running on Python 3.9 and Amazon Linux 2023.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-9fjmw .
```

## Run

```bash
docker run -p 8000:8000 horse-api-9fjmw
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

## Environment Variables

No environment variables are required to run this application.

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application served by uvicorn |

## Security Notes

- The container runs as a non-root user (`appuser`).
- For secret handling in production, use:
  - **ECS**: [Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Files

| File            | Description                                      |
|-----------------|--------------------------------------------------|
| `Dockerfile`    | Container build instructions                     |
| `.dockerignore` | Files excluded from the Docker build context     |
| `DOCKER.md`     | This file                                        |
| `VERSION`       | Build timestamp                                  |
