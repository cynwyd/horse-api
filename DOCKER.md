# Docker Instructions — horse-api-hbow1

## Overview

A FastAPI HTTP API service served by Uvicorn, running on Python 3.9 (Amazon Linux 2023).

- **Service name:** `horse-api-hbow1`
- **Port:** `8000`
- **Bind address:** `0.0.0.0`
- **Health check endpoint:** `GET /` → HTTP 200

## Build

Run the following command from the root of the extracted source directory:

```bash
docker build -t horse-api-hbow1 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-hbow1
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

A `VERSION` file containing the UTC build timestamp is baked into the image at `/app/VERSION` during the Docker build step. To inspect it:

```bash
docker run --rm horse-api-hbow1 cat /app/VERSION
```

## Environment Variables

No environment variables are required to start this application. Any future configuration should be injected at runtime via ECS task definitions or Kubernetes ConfigMaps/Secrets.

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
