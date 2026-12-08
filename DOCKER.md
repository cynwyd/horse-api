# Docker Instructions — horse-api-yzgxs

## Overview

A FastAPI HTTP API service running on Python 3.9 with uvicorn, served on port `8000`.

- **Service name:** `horse-api-yzgxs`
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Port:** `8000`
- **Health check:** `GET /` → HTTP 200

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-yzgxs .
```

## Run

```bash
docker run -p 8000:8000 horse-api-yzgxs
```

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION File

The Docker image includes a `/app/VERSION` file containing the UTC timestamp of the build:

```bash
docker run --rm horse-api-yzgxs cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

For secret management in production deployments:
- **ECS:** Use [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** Use [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
