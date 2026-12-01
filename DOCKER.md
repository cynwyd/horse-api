# Docker Build and Run Instructions — horse-api-o4v3e

## Overview

This is a Python FastAPI application served by uvicorn on port **8000**.

A `VERSION` file containing the build timestamp (UTC) is embedded in the image at `/app/VERSION`.

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-o4v3e .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-o4v3e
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
docker run --rm horse-api-o4v3e cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. All runtime configuration is provided via ECS task definitions or Kubernetes manifests in production.

---

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- For production secret management, use:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
