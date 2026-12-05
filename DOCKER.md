# Docker Instructions — horse-api-ln3tq

## Overview

A FastAPI-based HTTP API service served by Uvicorn.

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Port:** `8000`
- **Service Name:** `horse-api-ln3tq`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-ln3tq .
```

## Run

```bash
docker run -p 8000:8000 horse-api-ln3tq
```

## Health Check

```
GET http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

The Docker image includes a `/app/VERSION` file containing the build timestamp (UTC ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-ln3tq cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. All configuration is handled via ECS task definitions or Kubernetes manifests in the deployment pipeline.

## Secret Handling

For production deployments, use the following to manage secrets:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
