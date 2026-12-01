# horse-api-nphee — Docker Instructions

## Overview

A FastAPI-based REST API service running on Python 3 with uvicorn. The service exposes a single `GET /` endpoint returning a health/status response.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-nphee .
```

## Run

```bash
docker run -p 8000:8000 horse-api-nphee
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

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application (uvicorn)      |

## Environment Variables

No environment variables are required to start this application.

For production deployments on ECS or EKS, manage any secrets using:
- **ECS**: [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## VERSION File

The `VERSION` file is included in the image at `/app/VERSION` and contains the build timestamp.

## Notes

- The application runs as a non-root user (`appuser`) for security.
- The server binds to `0.0.0.0:8000` to accept connections from all interfaces inside the container.
- Service name: `horse-api-nphee` (suffix `-nphee` applied per project instructions).
