# Docker Instructions — horse-api-xk2dn

## Overview

This is a FastAPI application served by Uvicorn on port `8000`.

- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language:** Python 3.9
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Exposed Port:** `8000`
- **Run User:** `appuser` (non-root)

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-xk2dn .
```

## Run

```bash
docker run -p 8000:8000 horse-api-xk2dn
```

## Verify

```bash
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is generated at build time containing the UTC timestamp of the image build:

```bash
docker run --rm horse-api-xk2dn cat /app/VERSION
```

## Environment Variables

No environment variables are required for this application. All runtime configuration should be injected via ECS task definitions or Kubernetes manifests.

## Secret Handling

For any future secrets (API keys, credentials, etc.), use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
