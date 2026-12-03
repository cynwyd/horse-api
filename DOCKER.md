# Docker Instructions — horse-api-7pjr4

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn. The service binds to `0.0.0.0:8000` and includes a `VERSION` file generated at image build time containing the build timestamp.

## Prerequisites

- Docker installed and running

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-7pjr4 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-7pjr4
```

## Verify

Once running, verify the service is healthy:

```bash
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Check VERSION file

To inspect the build timestamp embedded in the image:

```bash
docker run --rm horse-api-7pjr4 cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

## Exposed Ports

| Port | Protocol | Description                  |
|------|----------|------------------------------|
| 8000 | HTTP     | FastAPI application (uvicorn) |

## Health Check

- **Path:** `GET /`
- **Expected HTTP status:** `200`

## Security Notes

- The application runs as a non-root user (`appuser`).
- For production deployments on ECS or EKS, manage any secrets via:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
