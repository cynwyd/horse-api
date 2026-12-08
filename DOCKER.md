# horse-api-5su5g — Docker Build & Run Guide

## Overview

A lightweight FastAPI HTTP API service running on Python 3 with Uvicorn as the ASGI server.

- **Service name:** `horse-api-5su5g`
- **Port:** `8000`
- **Health check:** `GET /` → `200 OK`

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-5su5g .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-5su5g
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

No environment variables are required to start the application.

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp (UTC ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-5su5g cat /app/VERSION
```

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn listens on `0.0.0.0:8000` inside the container.
- Logs are written to stdout — fully compatible with ECS/CloudWatch.
- For secret management in production, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [AWS Secrets Manager with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
