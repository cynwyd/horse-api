# Docker Instructions — horse-api-sb0en

## Overview

A lightweight FastAPI HTTP API service running on Uvicorn, containerized on Amazon Linux 2023.

- **Language:** Python 3
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Exposed Port:** 8000
- **Health Check:** `GET /` → HTTP 200

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-sb0en .
```

## Run

```bash
docker run -p 8000:8000 horse-api-sb0en
```

## Verify

```bash
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is written to `/app/VERSION` at image build time containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-sb0en cat /app/VERSION
```

## Environment Variables

No environment variables are required to start the application. The following can optionally be passed at runtime:

| Variable | Description | Default |
|---|---|---|
| *(none currently required)* | | |

## Security Notes

- The application runs as a non-root user (`appuser`).
- For production deployments on ECS, manage any secrets via [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html).
- For EKS deployments, use [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
