# Docker Instructions — horse-api-z3x05

## Overview

This is a Python FastAPI application served by Uvicorn on port **8000**.

- **Service name:** `horse-api-z3x05`
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-z3x05 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-z3x05
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

| Property | Value |
|---|---|
| **Endpoint** | `GET /` |
| **Expected HTTP status** | `200` |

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

## Ports

| Port | Protocol | Description |
|---|---|---|
| `8000` | HTTP | FastAPI application (Uvicorn) |

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- No secrets or credentials are required at runtime.
- For production deployments on ECS or EKS, manage any future secrets using:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Files

| File | Description |
|---|---|
| `Dockerfile` | Container build instructions |
| `.dockerignore` | Files excluded from the build context |
| `VERSION` | Build timestamp |
| `main.py` | FastAPI application entry point |
| `requirements.txt` | Python dependencies |
