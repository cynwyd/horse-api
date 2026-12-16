# Docker Instructions — horse-api-pf69d

## Overview

This is a FastAPI application served by Uvicorn on port `8000`.

- **Service name:** `horse-api-pf69d`
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language:** Python 3
- **Framework:** FastAPI `0.111.0`
- **ASGI Server:** Uvicorn `0.30.1`
- **Exposed port:** `8000`
- **Health check endpoint:** `GET /` → HTTP 200

---

## Build

The build accepts an optional `BUILD_TIMESTAMP` argument to embed a `VERSION` file in the image.

```bash
# From the root of the extracted source archive:
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  -t horse-api-pf69d \
  .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-pf69d
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to start this application.

---

## Secrets Handling

If secrets are introduced in future versions, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## VERSION File

The image contains a `/app/VERSION` file with the build timestamp passed via `BUILD_TIMESTAMP` build argument.

```bash
docker run --rm horse-api-pf69d cat /app/VERSION
```
