# horse-api-kvlkc — Docker Build & Run Guide

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn as the ASGI server.

- **Framework:** FastAPI 0.111.0
- **Server:** Uvicorn 0.30.1
- **Port:** 8000
- **Health endpoint:** `GET /` → `{"status": "healthy", "message": "Hello from inside the container!"}`

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

Build the image from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-kvlkc .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-kvlkc
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-kvlkc cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application. The following can be optionally provided at runtime:

| Variable | Description | Default |
|---|---|---|
| *(none)* | No required environment variables | — |

---

## Secret Handling

For production deployments, use AWS Secrets Manager to inject any future secrets:
- **ECS:** [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager integration for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- Uvicorn listens on `0.0.0.0:8000` to accept connections from outside the container.
- Logs are written to stdout/stderr and are compatible with Amazon CloudWatch Logs.
