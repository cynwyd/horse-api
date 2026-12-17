# Docker Instructions — horse-api-g0yy0

## Overview

This is a FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Port:** 8000
- **Health Check:** `GET /` → `200 OK`
- **VERSION file:** `/app/VERSION` (contains the build timestamp in ISO 8601 UTC format)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-g0yy0 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-g0yy0
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

Check the build timestamp embedded in the image:

```bash
docker run --rm horse-api-g0yy0 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application.

---

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
