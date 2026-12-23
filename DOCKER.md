# Docker Instructions

## Overview
FastAPI application (`main.py`) served by Uvicorn on port 8000, listening on `0.0.0.0`.
Service name: `app-jkywh`. The image contains a `/app/VERSION` file with the build timestamp (UTC).

## Build
The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py`, and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run
```
docker run --rm -p 8000:8000 horse-api
```

Test:
```
curl http://localhost:8000/
```
Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Environment variables
None required. The application does not read any environment variables.

## Persistent storage
None. The application is stateless.

## Secrets
The application uses no secrets. If secrets are added later, use AWS Secrets Manager with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Health check
HTTP `GET /` returns 200 on port 8000.
