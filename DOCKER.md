# Docker Instructions — horse-api-ooz61

## Overview

This is a FastAPI-based HTTP API service containerized on Amazon Linux 2023 with Python 3.

- **Service name:** `horse-api-ooz61`
- **Port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → HTTP 200

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-ooz61 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-ooz61
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Verify

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-ooz61 cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

For secret management in production deployments:
- **ECS:** Use [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** Use [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Notes

- The application runs as a non-root user (`appuser`) for security.
- uvicorn is bound to `0.0.0.0:8000` for container compatibility.
- Logs are written to stdout, compatible with ECS/CloudWatch log collection.
