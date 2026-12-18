# Docker Instructions — horse-api-98mm1

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn.

- **Service Name:** `horse-api-98mm1`
- **Port:** `8000`
- **Health Check:** `GET /` → HTTP 200
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-98mm1 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-98mm1
```

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-98mm1 cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. All configuration is provided at runtime via ECS task definitions or Kubernetes manifests.

## Secret Handling

If secrets are needed in the future, use:
- **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
