# Docker Instructions — horse-api-8rect

## Overview

This is a Python FastAPI application served by uvicorn, containerized on Amazon Linux 2023.

- **Service name:** horse-api-8rect
- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** uvicorn 0.30.1
- **Exposed Port:** 8000 (HTTP)
- **Health Check:** `GET /` → HTTP 200

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-8rect .
```

## Run

```bash
docker run -p 8000:8000 horse-api-8rect
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of the image build time.

To inspect it:
```bash
docker run --rm horse-api-8rect cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. All configuration is handled at runtime via ECS task definitions or Kubernetes manifests.

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
