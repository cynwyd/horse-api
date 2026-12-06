# Docker Instructions — horse-api-x2z94

## Overview

This is a FastAPI-based HTTP API service served by Uvicorn on port `8000`.

A `VERSION` file containing the build timestamp (UTC, ISO 8601) is embedded in the image at `/app/VERSION`.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-x2z94 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-x2z94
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

## View VERSION File

```bash
docker run --rm horse-api-x2z94 cat /app/VERSION
```

## Environment Variables

No environment variables are required for this application. All runtime configuration is provided via ECS task definitions or Kubernetes manifests.

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application served by Uvicorn |

## Notes

- The application runs as a non-root user (`appuser`) for security.
- For secret management in production, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [AWS Secrets Manager / KMS with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
