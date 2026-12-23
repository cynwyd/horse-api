# Docker Instructions

## Overview
FastAPI service (Python 3, Uvicorn) built on Amazon Linux 2023. The container runs as a non-root user (`appuser`) and listens on port 8000.

## Build
The build context must be the root of the extracted source directory (the directory containing the `Dockerfile`).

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

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Ports
| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI/Uvicorn API. Health check: `GET /` returns 200 |

## Environment Variables
The application does not read any environment variables.

## VERSION file
The image build writes a UTC timestamp to `/app/VERSION`. To read it:

```
docker run --rm horse-api cat /app/VERSION
```

## Secrets
The application does not use secrets. If secrets are added later, use AWS Secrets Manager with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake them into the image.
