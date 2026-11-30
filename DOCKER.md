# Docker Instructions — horse-api-c8tgl

## Overview

A FastAPI-based REST API served via uvicorn on port **8000**.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-c8tgl .
```

## Run

```bash
docker run -p 8000:8000 horse-api-c8tgl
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

A `VERSION` file is generated at build time containing the UTC timestamp of the build (e.g., `20260101T120000Z`). It is located at `/app/VERSION` inside the container.

## Environment Variables

No environment variables are required to run this application.

## Secret Handling

For production deployments, manage any secrets via:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0:8000` to accept connections from all interfaces.
- Service name: `horse-api-c8tgl`
