# Docker Instructions — horse-api-7xq8w

## Overview

A FastAPI-based HTTP API service served by Uvicorn on port 8000.

- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Exposed Port:** `8000` (HTTP)
- **Health Check:** `GET /` → HTTP 200

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-7xq8w .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-7xq8w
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

No environment variables are required for this application. All configuration is handled at runtime via ECS task definitions or Kubernetes manifests.

---

## VERSION File

The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp.

```bash
docker run --rm horse-api-7xq8w cat /app/VERSION
```

---

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- No secrets or credentials are embedded in the image.
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
