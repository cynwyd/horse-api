# horse-api-sn54x — Docker Build & Run Guide

## Overview

| Property | Value |
|---|---|
| **Service Name** | `horse-api-sn54x` |
| **Language** | Python 3 |
| **Framework** | FastAPI `0.111.0` |
| **ASGI Server** | Uvicorn `0.30.1` |
| **Port** | `8000` |
| **Base Image** | `public.ecr.aws/amazonlinux/amazonlinux:2023` |

---

## Build

Run the following command from the **root of the extracted source directory**:

```bash
# From the root of the extracted source archive:
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  -t horse-api-sn54x \
  .
```

> **Note:** The `BUILD_TIMESTAMP` build argument is used to write a `VERSION` file into the image at `/app/VERSION`. Pass any timestamp string you prefer (ISO 8601 recommended).

---

## Run

```bash
docker run -d \
  --name horse-api-sn54x \
  -p 8000:8000 \
  horse-api-sn54x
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

No environment variables are required to run this application.

---

## Secrets Management

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Stopping the Container

```bash
docker stop horse-api-sn54x
docker rm horse-api-sn54x
```

---

## Inspecting the VERSION File

```bash
docker run --rm horse-api-sn54x cat /app/VERSION
```
