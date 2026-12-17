# Docker Instructions — horse-api-pgg0s

## Overview

A minimal FastAPI REST API served by Uvicorn (ASGI), running on port **8000**.

- **Service name:** `horse-api-pgg0s`
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language/Runtime:** Python 3.9
- **Framework:** FastAPI + Uvicorn
- **Exposed port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → HTTP 200

---

## Build

```bash
# From the root of the extracted source archive:
docker build -t horse-api-pgg0s .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-pgg0s
```

The API will be available at: http://localhost:8000

---

## Health Check

```bash
curl http://localhost:8000/
# Expected response: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to start the application. All runtime configuration should be injected via ECS task definitions or Kubernetes manifests.

---

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Files

| File | Description |
|---|---|
| `Dockerfile` | Container build definition |
| `.dockerignore` | Files excluded from the build context |
| `VERSION` | Timestamp of the containerization build |
| `main.py` | FastAPI application entry point |
| `requirements.txt` | Python dependencies |
