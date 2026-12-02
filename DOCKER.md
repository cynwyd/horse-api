# horse-api-py0t1 — Docker Build & Run Guide

## Overview

A FastAPI HTTP API service served by Uvicorn on port `8000`.

- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language:** Python 3
- **Framework:** FastAPI + Uvicorn
- **Port:** `8000`
- **Health endpoint:** `GET /` → `{"status": "healthy", ...}`
- **Run user:** `appuser` (non-root)

---

## Build

The build context must be the root of the extracted source directory (where `main.py` and `requirements.txt` reside).

```bash
# From the root of the extracted source archive:
docker build -t horse-api-py0t1 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-py0t1
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Environment Variables

No environment variables are required to start the application. All configuration is handled at runtime via ECS task definitions or Kubernetes manifests.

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

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-py0t1 cat /app/VERSION
```

---

## Secret Handling

This application has no secrets at this time. If secrets are added in the future, use:

- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

Do **not** hardcode secrets in the Dockerfile or source code.
