# Docker Instructions — horse-api-36gmv

## Overview

A FastAPI application served by Uvicorn on port **8000**.

- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Service Name:** horse-api-36gmv

## Build

Run the following command from the root of the extracted source directory:

```bash
docker build -t horse-api-36gmv .
```

## Run

```bash
docker run -p 8000:8000 horse-api-36gmv
```

## Health Check

The application exposes a health endpoint at the root path:

```
GET http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Environment Variables

No environment variables are required for this application.

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp.

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- For secret management in production deployments, use:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
