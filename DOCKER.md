# Docker Instructions — horse-api-ktsw6

## Overview

This is a FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.

- **Language**: Python 3
- **Framework**: FastAPI
- **ASGI Server**: Uvicorn
- **Port**: 8000
- **Service Name**: horse-api-ktsw6

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-ktsw6 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-ktsw6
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

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the UTC timestamp of the image build time.

To inspect it:

```bash
docker run --rm horse-api-ktsw6 cat /app/VERSION
```

## Environment Variables

No environment variables are required to start this application. Any future configuration should be injected via ECS task definitions or Kubernetes manifests — do **not** hardcode values in the Dockerfile.

## Secret Handling

For sensitive environment variables (API keys, credentials, etc.), use:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Exposed Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI application served by Uvicorn |

## Health Check

- **Path**: `GET /`
- **Expected HTTP status**: `200`
