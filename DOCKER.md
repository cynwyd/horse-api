# Docker Build and Run Instructions — horse-api-kh8q4

## Overview

This is a Python FastAPI application served by Uvicorn on port `8000`.

A `VERSION` file is embedded in the image at `/app/VERSION` using the `BUILD_TIMESTAMP` build argument.

## Build

From the root of the extracted source directory:

```bash
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  -t horse-api-kh8q4 \
  .
```

## Run

```bash
docker run -p 8000:8000 horse-api-kh8q4
```

## Verify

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

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI application port |

## Health Check

- **Path:** `GET /`
- **Expected HTTP status:** `200`

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
