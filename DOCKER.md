# Docker Build and Run Instructions — horse-api-c5f46

## Overview

This document describes how to build and run the `horse-api-c5f46` Docker image standalone, outside the automated pipeline.

- **Language:** Python 3
- **Framework:** FastAPI + Uvicorn (ASGI)
- **Port:** `8000`
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Runs as:** `appuser` (non-root)

---

## Build

The build context must be the root of the extracted source directory (where `main.py` and `requirements.txt` reside).

```bash
# From the root of the extracted source archive:
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  -t horse-api-c5f46 \
  .
```

> **Note:** `BUILD_TIMESTAMP` is written to `/app/VERSION` inside the image. If omitted, the `VERSION` file will be empty.

---

## Run

```bash
docker run -d \
  --name horse-api-c5f46 \
  -p 8000:8000 \
  horse-api-c5f46
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required for this application to start. All configuration is self-contained.

---

## Secrets Management

For production deployments on AWS, use the following to manage any future secrets:

- **ECS:** [Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Stop and Remove

```bash
docker stop horse-api-c5f46
docker rm horse-api-c5f46
```
