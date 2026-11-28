# Docker Instructions — horse-api-gj9r2

## Overview

A FastAPI-based HTTP API service served by Uvicorn on port **8000**.

- **Service name:** `horse-api-gj9r2`
- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Port:** 8000

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-gj9r2 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-gj9r2
```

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

No environment variables are required to start the application. If needed in the future, pass them via `-e` flags or an env file:

```bash
docker run -p 8000:8000 -e MY_VAR=value horse-api-gj9r2
```

For production deployments on ECS or EKS, use the following for secret management:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager / KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Files

| File | Description |
|---|---|
| `Dockerfile` | Container build definition |
| `.dockerignore` | Files excluded from the build context |
| `VERSION` | Timestamp of the containerization build |
| `main.py` | FastAPI application entry point |
| `requirements.txt` | Python dependencies |
