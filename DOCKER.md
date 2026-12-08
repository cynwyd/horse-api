# Docker Instructions — horse-api-7f18u

## Overview

A FastAPI-based HTTP API service served by Uvicorn, running on Python 3.
The image includes a `VERSION` file at `/app/VERSION` containing the UTC timestamp of when the image was built.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-7f18u .
```

## Run

```bash
docker run -p 8000:8000 horse-api-7f18u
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
docker run --rm horse-api-7f18u cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

## Port

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI application port |

## Security Notes

- The application runs as a non-root user (`appuser`).
- For production deployments, manage secrets using:
  - **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS**: [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
