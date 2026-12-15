# Docker Build and Run Instructions — horse-api-p49h7

## Overview

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn
- **Port:** 8000

## Prerequisites

- Docker installed and running

## Build

From the root of the extracted source directory:

```bash
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  -t horse-api-p49h7 \
  .
```

The `BUILD_TIMESTAMP` build argument is written to `/app/VERSION` inside the image. If omitted, the VERSION file will be empty.

## Run

```bash
docker run -p 8000:8000 horse-api-p49h7
```

## Verify

```bash
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Environment Variables

No environment variables are required to start this application.

## Notes

- The application runs as a non-root user (`appuser`) for security.
- The `/app/VERSION` file inside the container contains the build timestamp passed via `BUILD_TIMESTAMP`.
- For secret handling in production, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [AWS Secrets Manager / KMS with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
