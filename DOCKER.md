# horse-api-onggy — Docker Instructions

## Overview

A FastAPI-based HTTP API service that returns health/status responses.

- **Language:** Python 3
- **Framework:** FastAPI `0.111.0`
- **ASGI Server:** Uvicorn `0.30.1`
- **Port:** `8000` (HTTP)
- **Service Name:** `horse-api-onggy`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-onggy .
```

## Run

```bash
docker run -p 8000:8000 horse-api-onggy
```

## Health Check

```
GET http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is generated at build time and stored at `/app/VERSION` inside the container. It contains the UTC timestamp of when the image was built (ISO 8601 format).

To inspect it:
```bash
docker run --rm horse-api-onggy cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. The service binds to `0.0.0.0:8000` by default.

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
