# Docker Instructions

## Overview
FastAPI service (service name: `api-yu0kz`) served by uvicorn on port 8000. The image is based on Amazon Linux 2023 and runs as a non-root user (`appuser`). A `/app/VERSION` file holds the image build timestamp (UTC).

## Build
The build context must be the root of the extracted source directory.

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

Check the build version:
```
docker run --rm --entrypoint cat horse-api /app/VERSION
```

## Ports
| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI API. Health check path: `/` (expects 200) |

## Environment variables
The application requires no environment variables.

## Secrets
The application uses no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.
