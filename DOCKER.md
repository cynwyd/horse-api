# Docker Instructions — horse-api-qsiws

## Overview

A lightweight FastAPI HTTP API served by Uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Service Name:** `horse-api-qsiws`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-qsiws .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-qsiws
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

No environment variables are required for this application. All runtime configuration is provided via ECS task definitions or Kubernetes manifests.

---

## VERSION File

The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp.

```bash
docker run --rm horse-api-qsiws cat /app/VERSION
```

---

## Secret Handling

For production deployments, manage any secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
