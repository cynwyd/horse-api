# horse-api-bxcbm — Docker Build & Run Guide

## Overview

A FastAPI HTTP API service served by Uvicorn, running on port **8000**.  
The `VERSION` file embedded in the image contains the build timestamp.

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

The build context must be the **root of the extracted source directory** (where `Dockerfile`, `main.py`, `requirements.txt`, and `VERSION` reside).

```bash
# From the root of the extracted source archive:
docker build -t horse-api-bxcbm .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-bxcbm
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

No environment variables are required to start the application. Configuration is provided at deployment time via ECS task definitions or Kubernetes manifests.

---

## Secrets Handling

For production deployments, manage secrets using:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0:8000`, making it accessible from outside the container.
- The `VERSION` file at `/app/VERSION` contains the build timestamp.
