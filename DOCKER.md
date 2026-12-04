# Docker Build & Run Instructions — horse-api-uu2gr

## Overview

- **Language:** Python 3
- **Framework:** FastAPI (ASGI server: Uvicorn)
- **Port:** 8000 (HTTP)
- **Service Name:** horse-api-uu2gr

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-uu2gr .
```

## Run

```bash
docker run -p 8000:8000 horse-api-uu2gr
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

A `VERSION` file is generated at build time containing the UTC timestamp of the build:

```bash
docker run --rm horse-api-uu2gr cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

## Secret Handling

If secrets are needed in future iterations, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
