# horse-api-dvliy — Docker Build & Run Guide

## Overview

A FastAPI-based HTTP API service running on Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-dvliy`
- **Port:** `8000` (HTTP)
- **Health check:** `GET /` → `200 OK`

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-dvliy .
```

To embed a build timestamp in the `VERSION` file:

```bash
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  -t horse-api-dvliy .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-dvliy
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

No environment variables are required to start this application. All runtime configuration is provided via ECS task definitions or Kubernetes manifests.

---

## Security Notes

- The container runs as a non-root user (`appuser`).
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
