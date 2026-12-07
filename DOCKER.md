# Docker Instructions — horse-api-4mwcy

## Overview

A lightweight FastAPI HTTP API served via uvicorn. The service exposes a single `GET /` endpoint returning a health/status response.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** uvicorn
- **Port:** `8000`
- **Service Name:** `horse-api-4mwcy`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-4mwcy .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-4mwcy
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

No environment variables are required to start the application. The following can be optionally overridden at runtime via ECS task definitions or Kubernetes manifests:

| Variable | Description | Default |
|---|---|---|
| *(none required)* | — | — |

> **Secret handling:** For any secrets introduced in future versions, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [AWS Secrets Manager / KMS with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).

---

## Files

| File | Description |
|---|---|
| `Dockerfile` | Container build definition |
| `.dockerignore` | Files excluded from the Docker build context |
| `VERSION` | Timestamp of the containerization build |
| `main.py` | FastAPI application entry point |
| `requirements.txt` | Python dependencies |
