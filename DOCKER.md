# Docker Instructions — horse-api-jl8bc

## Overview

A FastAPI HTTP API service served by uvicorn, running on port `8000`.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-jl8bc .
```

## Run

```bash
docker run -p 8000:8000 horse-api-jl8bc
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

A `VERSION` file is included at `/app/VERSION` inside the container, containing the UTC timestamp of when the image was built.

```bash
docker run --rm horse-api-jl8bc cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. The uvicorn server binds to `0.0.0.0:8000` by default.

## Security Notes

- The application runs as a non-root user (`appuser`).
- For production deployments on ECS or EKS, manage any secrets via:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
