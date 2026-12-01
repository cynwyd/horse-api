# Docker Instructions — horse-api-709up

## Overview

A Python FastAPI application served by Uvicorn on port `8000`.

## Build

The build accepts an optional `BUILD_TIMESTAMP` argument to embed a `VERSION` file in the image.

```bash
# From the root of the extracted source directory:
docker build \
  --build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")" \
  -t horse-api-709up \
  .
```

## Run

```bash
docker run -p 8000:8000 horse-api-709up
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Health Check

```
GET /
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Environment Variables

No environment variables are required to start the application.

## Notes

- The application runs as a non-root user (`appuser`) for security.
- The `VERSION` file is located at `/app/VERSION` inside the container and contains the build timestamp passed via `BUILD_TIMESTAMP`.
- For secret handling in production, use [ECS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS Secrets Manager / KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
