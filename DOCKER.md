# Docker Instructions — horse-api-b0c6b

## Overview

This is a FastAPI-based REST API service containerized on Amazon Linux 2023.

- **Language:** Python 3.9
- **Framework:** FastAPI
- **Server:** Uvicorn
- **Port:** 8000 (HTTP)
- **Service Name:** horse-api-b0c6b

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-b0c6b .
```

## Run

```bash
docker run -p 8000:8000 horse-api-b0c6b
```

## Verify

Once running, the API is accessible at:

```
http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

The Docker image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-b0c6b cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. The service is fully self-contained.

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Health Check

| Path | Method | Expected Status |
|------|--------|-----------------|
| `/`  | GET    | 200             |
