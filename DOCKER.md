# horse-api-ruthn — Docker Build & Run Guide

## Overview

A FastAPI-based Python REST API service served via Uvicorn on port `8000`.

---

## Prerequisites

- Docker installed and running
- Access to the source repository root

---

## Build

The build context must be the **root of the extracted source directory** (where `main.py` and `requirements.txt` reside).

```bash
# From the root of the extracted source archive:
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  -t horse-api-ruthn \
  .
```

---

## Run

```bash
docker run -d \
  --name horse-api-ruthn \
  -p 8000:8000 \
  horse-api-ruthn
```

---

## Verify

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are currently required by the application.

---

## Ports

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI application port |

---

## Health Check

- **Path:** `GET /`
- **Expected HTTP status:** `200`

---

## VERSION File

The `VERSION` file at `/app/VERSION` inside the container contains the build timestamp passed via the `BUILD_TIMESTAMP` build argument. To inspect it:

```bash
docker run --rm horse-api-ruthn cat /app/VERSION
```

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Stop & Remove

```bash
docker stop horse-api-ruthn && docker rm horse-api-ruthn
```
