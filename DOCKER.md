# Docker Instructions — horse-api-85riv

## Overview

A lightweight FastAPI HTTP API service running on Python 3 with uvicorn.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** uvicorn
- **Exposed Port:** 8000
- **Service Name:** horse-api-85riv

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-85riv .
```

## Run

```bash
docker run -p 8000:8000 horse-api-85riv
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

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of when the image was built.

To inspect it:
```bash
docker run --rm horse-api-85riv cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. All configuration is self-contained.

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
