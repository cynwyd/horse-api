# Docker Instructions — horse-api-k1tpc

## Overview

A FastAPI HTTP API service served by Uvicorn on port 8000.

- **Service name:** `horse-api-k1tpc`
- **Language:** Python 3
- **Framework:** FastAPI + Uvicorn
- **Port:** 8000
- **Health check:** `GET /` → HTTP 200

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-k1tpc .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-k1tpc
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

No environment variables are required for this application.

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp.

---

## Secret Handling

For production deployments, use:
- **ECS:** [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
