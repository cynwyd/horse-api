# horse-api — Docker Build & Run Guide

## Overview

A FastAPI HTTP API service served by Uvicorn on port **8000**.

## Prerequisites

- Docker installed and running
- Access to the internet (to pull the base image and Python packages on first build)

## Build

Run the following command from the **root of the extracted source directory** (the directory containing the `Dockerfile`):

```bash
# Build the image (VERSION file will contain "unknown" unless BUILD_TIMESTAMP is supplied)
docker build -t horse-api .

# Build with a VERSION file containing the current timestamp
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  -t horse-api .
```

## Run

```bash
docker run --rm -p 8000:8000 horse-api
```

The API will be available at: http://localhost:8000

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION File

The image contains a `/app/VERSION` file written at build time. To inspect it:

```bash
docker run --rm horse-api cat /app/VERSION
```

Pass `--build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"` at build time to embed the actual timestamp. If the argument is omitted, the file will contain `unknown`.

## Environment Variables

No environment variables are required to start the application.

## Secrets Handling

For production deployments, use:
- **ECS**: [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Exposed Port

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI application served by Uvicorn |
