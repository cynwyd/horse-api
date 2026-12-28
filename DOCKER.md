# Docker Instructions

## Overview
FastAPI service (`api-0qpa1`) served by uvicorn on port 8000, built on Amazon Linux 2023. The image runs as a non-root user (`appuser`) and includes a `/app/VERSION` file containing the build timestamp (UTC).

## Build
The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run
```
docker run --rm -p 8000:8000 horse-api
```

Test the service:
```
curl http://localhost:8000/
```
Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

Check the version file:
```
docker run --rm horse-api cat /app/VERSION
```

## Ports
| Port | Protocol | Description | Health check |
|------|----------|-------------|--------------|
| 8000 | HTTP | FastAPI API (uvicorn), bound to 0.0.0.0 | `GET /` returns 200 |

## Environment variables
None required. The application does not read any environment variables.

## Secrets
The application uses no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) (Secrets Manager or KMS encryption) instead of baking them into the image.

## Persistent storage
None. The service is stateless.
