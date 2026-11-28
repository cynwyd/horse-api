# Docker Instructions — horse-api-t7she

## Overview

A lightweight FastAPI REST API service running on Python 3 with Uvicorn as the ASGI server.

- **Service name:** `horse-api-t7she`
- **Port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → HTTP 200

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-t7she .
```

## Run

```bash
docker run -p 8000:8000 horse-api-t7she
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION File

The Docker image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-t7she cat /app/VERSION
# Example output: 2024-01-15T10:30:00Z
```

## Environment Variables

No environment variables are required to run this application.

## Secret Handling

If secrets are needed in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
