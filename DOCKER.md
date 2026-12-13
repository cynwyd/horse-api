# Docker Instructions — horse-api-4udmq

## Overview

A FastAPI-based HTTP REST API served by Uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Service Name:** horse-api-4udmq
- **Exposed Port:** `8000`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-4udmq .
```

## Run

```bash
docker run -p 8000:8000 horse-api-4udmq
```

## Verify

Once running, verify the application is healthy:

```bash
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Environment Variables

No environment variables are required to start the application. Any future configuration should be injected at runtime via environment variables.

## VERSION File

The `VERSION` file at the root of the image contains the build timestamp:

```bash
docker run --rm horse-api-4udmq cat /app/VERSION
```

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
