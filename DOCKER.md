# Docker Instructions — horse-api-ct1hd

## Overview

A minimal FastAPI HTTP API served by Uvicorn on port 8000.

- **Service name:** `horse-api-ct1hd`
- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI server:** Uvicorn
- **Exposed port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → HTTP 200

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-ct1hd .
```

## Run

```bash
docker run -p 8000:8000 horse-api-ct1hd
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-ct1hd cat /app/VERSION
```

## Environment Variables

No environment variables are required for this application.

## Security Notes

- The container runs as a non-root user (`appuser`).
- For secret management in production deployments:
  - **ECS:** Use [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** Use [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
