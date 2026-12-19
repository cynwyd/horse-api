# Docker Instructions

## Overview
FastAPI application served with Uvicorn on port 8000, built on Amazon Linux 2023. The image contains a `/app/VERSION` file holding the UTC build timestamp. The container runs as a non-root user (`appuser`).

## Build
The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-ihe7z .
```

## Run
```
docker run --rm -p 8000:8000 horse-api-ihe7z
```

## Test
```
curl http://localhost:8000/
# {"status":"healthy","message":"Hello from inside the container!"}
```

Check the build timestamp:
```
docker run --rm horse-api-ihe7z cat /app/VERSION
```

## Environment variables
The application does not require any environment variables.

## Secrets
The application has no secrets. If secrets are added later, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS security best practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) (Secrets Manager or KMS encryption) rather than hardcoding them.

## Health check
`GET /` returns HTTP 200.
