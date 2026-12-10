# horse-api-rmy38 — Docker Build & Run Guide

## Overview

A FastAPI-based HTTP API service served by Uvicorn. The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp (UTC ISO-8601).

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-rmy38 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-rmy38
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

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application (Uvicorn ASGI) |

---

## Environment Variables

No environment variables are required to start this application.

---

## VERSION File

The image embeds a build timestamp at `/app/VERSION`:

```bash
docker run --rm horse-api-rmy38 cat /app/VERSION
```

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- No secrets or credentials are required at runtime.
- For production deployments on ECS or EKS, manage any future secrets using:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
