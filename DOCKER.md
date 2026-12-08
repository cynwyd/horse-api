# Docker Instructions — horse-api-h3svf

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn as the ASGI server.
The image includes a `VERSION` file at `/app/VERSION` containing the UTC timestamp of the build.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-h3svf .
```

## Run

```bash
docker run -p 8000:8000 horse-api-h3svf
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
docker run --rm horse-api-h3svf cat /app/VERSION
```

## Environment Variables

No environment variables are required to start the application. Additional configuration
can be injected at runtime via ECS task definitions or Kubernetes pod specs.

## Security Notes

- The application runs as a non-root user (`appuser`).
- For secret management in production, use:
  - **ECS**: [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Exposed Port

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI / uvicorn server |
