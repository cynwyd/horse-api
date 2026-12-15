# Docker Instructions — horse-api-5jsi5

## Overview

This is a FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.

- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Port:** 8000
- **Service Name:** horse-api-5jsi5

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-5jsi5 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-5jsi5
```

## Verify

Once running, the API is accessible at:

```
http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is embedded at `/app/VERSION` inside the container, containing the UTC timestamp of the image build time. To inspect it:

```bash
docker run --rm horse-api-5jsi5 cat /app/VERSION
```

## Environment Variables

No environment variables are required for this application to start. All configuration is handled via ECS task definitions or Kubernetes manifests in the deployment pipeline.

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn is bound to `0.0.0.0` to accept connections from outside the container.
- Logs are written to stdout/stderr, compatible with ECS/CloudWatch and Kubernetes logging.
