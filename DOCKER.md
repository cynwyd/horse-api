# Docker Instructions — horse-api-g298p

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn as the ASGI server.

- **Service name:** `horse-api-g298p`
- **Port:** `8000`
- **Health check:** `GET /` → HTTP 200
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Run user:** `appuser` (non-root)

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-g298p .
```

## Run

```bash
docker run -p 8000:8000 horse-api-g298p
```

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-g298p cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

## Secret Handling

If secrets are needed in future, use:
- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
