# Docker Instructions — horse-api-30q1z

## Overview

This is a FastAPI-based REST API service containerized on Amazon Linux 2023.

- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0 with Uvicorn 0.30.1
- **Port:** 8000 (HTTP)
- **Health check endpoint:** `GET /` → HTTP 200

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-30q1z .
```

## Run

```bash
docker run -p 8000:8000 horse-api-30q1z
```

The API will be available at: http://localhost:8000

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-30q1z cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. Any future configuration should be injected via environment variables at runtime (e.g., via ECS task definitions or Kubernetes ConfigMaps/Secrets).

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
