# horse-api-um15n — Docker Instructions

## Overview

A FastAPI-based HTTP API served by Uvicorn on port **8000**.

- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Runs as:** `appuser` (non-root)
- **VERSION file:** `/app/VERSION` — contains the UTC timestamp from image build time

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-um15n .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-um15n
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

No environment variables are required to start this application. All runtime configuration can be injected via ECS task definitions or Kubernetes manifests.

---

## Secrets Handling

This application has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Inspect VERSION file

```bash
docker run --rm horse-api-um15n cat /app/VERSION
```
