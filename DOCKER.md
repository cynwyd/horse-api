# Docker Instructions — horse-api-0kga0

## Overview

A Python FastAPI service exposing a single health/status endpoint, served by uvicorn on port 8000.

- **Service Name:** `horse-api-0kga0`
- **Language:** Python 3
- **Framework:** FastAPI
- **Port:** `8000` (HTTP)
- **Health Check:** `GET /` → `200 OK`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-0kga0 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-0kga0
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

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` with the build timestamp.

---

## Environment Variables

No environment variables are required to run this application.

---

## Secret Handling

For production deployments, use:
- **ECS:** [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
