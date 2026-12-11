# Docker Instructions — horse-api-r777e

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn as the ASGI server.

- **Service name:** `horse-api-r777e`
- **Port:** `8000`
- **Health check:** `GET /` → `{"status": "healthy", "message": "Hello from inside the container!"}`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-r777e .
```

## Run

```bash
docker run -p 8000:8000 horse-api-r777e
```

## Verify

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Check VERSION file

The image includes a `/app/VERSION` file containing the build timestamp:

```bash
docker run --rm horse-api-r777e cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

For secret management in production deployments:
- **ECS:** Use [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** Use [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Notes

- The container runs as a non-root user (`appuser`) for security.
- Uvicorn listens on `0.0.0.0:8000` to accept connections from all interfaces.
- The `LABEL service-name="horse-api-r777e"` is applied to the image for identification.
