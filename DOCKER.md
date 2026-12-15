# horse-api — Docker Build & Run Guide

## Overview

A FastAPI-based HTTP API served by Uvicorn. The image includes a `VERSION` file at `/app/VERSION` containing the UTC timestamp of when the image was built.

---

## Prerequisites

- Docker installed and running
- Internet access to pull the base image (`public.ecr.aws/amazonlinux/amazonlinux:2023`) and Python packages

---

## Build

Run the following command from the **root of the extracted source directory** (the directory containing the `Dockerfile`):

```bash
# From the root of the extracted source archive:
docker build -t horse-api .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
# Health check
curl http://localhost:8000/

# Expected response:
# {"status":"healthy","message":"Hello from inside the container!"}

# Check the VERSION file (build timestamp)
docker run --rm horse-api cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. The application has no external dependencies (no database, cache, or messaging service).

---

## Exposed Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI application served by Uvicorn |

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- The `VERSION` file at `/app/VERSION` contains the UTC build timestamp (e.g., `2024-01-15T10:30:00Z`).
