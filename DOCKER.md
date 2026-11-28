# Docker Instructions — horse-api-ckp7s

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn as the ASGI server.

- **Port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → `200 OK`
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Run as:** `appuser` (non-root)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-ckp7s .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-ckp7s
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

No required environment variables. The application is stateless and has no external dependencies.

---

## VERSION File

The image includes a `/app/VERSION` file containing the build timestamp. To inspect it:

```bash
docker run --rm horse-api-ckp7s cat /app/VERSION
```

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:

- **ECS:** [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
