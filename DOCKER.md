# Docker Instructions — horse-api-lw5rz

## Overview

This is a FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.
The service name is `horse-api-lw5rz`.

A `VERSION` file containing the build timestamp (UTC, ISO 8601) is generated at image build time and stored at `/app/VERSION`.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-lw5rz .
```

## Run

```bash
docker run -p 8000:8000 horse-api-lw5rz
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

## Verify VERSION File

```bash
docker run --rm horse-api-lw5rz cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. Any future configuration should be injected via ECS task definitions or Kubernetes ConfigMaps/Secrets.

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Exposed Port

| Port | Protocol | Description                  |
|------|----------|------------------------------|
| 8000 | HTTP     | FastAPI application (Uvicorn)|
