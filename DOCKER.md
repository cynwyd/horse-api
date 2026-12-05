# horse-api-dfso5 — Docker Instructions

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn as the ASGI server.
The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp (UTC ISO 8601).

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-dfso5 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-dfso5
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

## Exposed Ports

| Port | Protocol | Description                  |
|------|----------|------------------------------|
| 8000 | HTTP     | FastAPI application (Uvicorn)|

## Environment Variables

No environment variables are required to start the application.
For production deployments on ECS or EKS, inject any runtime configuration via task definition environment variables or Secrets Manager.

## Secret Handling

For sensitive configuration values, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## VERSION File

The image contains `/app/VERSION` with the build timestamp in UTC ISO 8601 format (e.g., `2024-12-05T00:55:00Z`).

```bash
docker run --rm horse-api-dfso5 cat /app/VERSION
```
