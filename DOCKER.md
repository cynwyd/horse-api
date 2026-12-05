# horse-api-q447s — Docker Build & Run Guide

## Overview

A FastAPI-based HTTP API service. The container runs uvicorn bound to `0.0.0.0:8000` as a non-root user (`appuser`). A `VERSION` file containing the build timestamp is included at `/app/VERSION`.

---

## Prerequisites

- Docker installed and running
- Internet access to pull the base image (`public.ecr.aws/amazonlinux/amazonlinux:2023`) and Python packages

---

## Build

Run the following command from the **root of the extracted source directory** (the directory containing the `Dockerfile`):

```bash
# From the root of the extracted source archive:
docker build -t horse-api-q447s .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-q447s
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

## Verify VERSION File

```bash
docker run --rm horse-api-q447s cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start this application. All configuration is provided at runtime via ECS task definitions or Kubernetes manifests.

---

## Secret Handling

For production deployments, use the following to manage secrets:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Exposed Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI application served by uvicorn |

---

## Notes

- The container runs as non-root user `appuser` for security.
- `index.js` was not found in this repository — the hostname update instruction (`127.0.0.1` → `0.0.0.0`) was not applicable and was skipped.
- The service name suffix `-q447s` has been applied: image is tagged `horse-api-q447s`.
