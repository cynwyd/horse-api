# Docker Instructions — horse-api-mhjv7

## Overview

This is a Python FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-mhjv7`
- **Port:** `8000` (HTTP)
- **Health check:** `GET /` → `200 OK`
- **VERSION file:** `/app/VERSION` — contains the UTC timestamp of the image build

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-mhjv7 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-mhjv7
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Inspect VERSION file

```bash
docker run --rm horse-api-mhjv7 cat /app/VERSION
```

## Environment Variables

No environment variables are required for this application. Any runtime configuration should be injected via ECS task definitions or Kubernetes manifests.

## Secret Handling

For sensitive configuration values, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
