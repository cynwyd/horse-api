# Docker Instructions — horse-api-rwll3

## Overview

This is a FastAPI-based HTTP API service (`horse-api-rwll3`) running on Python 3 with Uvicorn as the ASGI server.

- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0 + Uvicorn 0.30.1
- **Port:** `8000`
- **Health Check:** `GET /` → `200 OK`

---

## Build

From the root of the extracted source directory:

```bash
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  -t horse-api-rwll3 \
  .
```

> The `BUILD_TIMESTAMP` build argument is written to `/app/VERSION` inside the image.

---

## Run

```bash
docker run -p 8000:8000 horse-api-rwll3
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Environment Variables

No environment variables are required to start the application. The following can be optionally provided at runtime:

| Variable | Description | Default |
|---|---|---|
| *(none required)* | — | — |

> For production deployments on ECS or EKS, manage secrets via:
> - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
> - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## VERSION File

The image includes a `/app/VERSION` file containing the build timestamp passed via `BUILD_TIMESTAMP` at build time.

```bash
docker run --rm horse-api-rwll3 cat /app/VERSION
```
