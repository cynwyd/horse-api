# Docker Instructions

## Overview
FastAPI service (Python 3, Uvicorn) listening on port 8000. Service name: `api-qebup`.

The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build

```
# From the root of the extracted source archive:
docker build -t api-qebup .
```

## Run

```
docker run --rm -p 8000:8000 api-qebup
```

Test:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Environment variables
None required.

## Secrets
The application uses no secrets. If secrets are added later, use AWS Secrets Manager with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
