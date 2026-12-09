# Docker Instructions — horse-api-0i4eb

## Overview

A FastAPI-based REST API service running on Python 3 with uvicorn. The service exposes a single `GET /` endpoint returning a health/status JSON response.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-0i4eb .
```

## Run

```bash
docker run -p 8000:8000 horse-api-0i4eb
```

The API will be available at: `http://localhost:8000`

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

The Docker image includes a `/app/VERSION` file containing the build timestamp (UTC ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-0i4eb cat /app/VERSION
```

## Port

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI application port |

## Environment Variables

No environment variables are required to run this application.

## Secret Handling

For production deployments, use:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0` to accept connections from all interfaces inside the container.
- Service name: `horse-api-0i4eb`
