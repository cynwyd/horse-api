# Docker Instructions — horse-api-8cabk

## Overview

This is a FastAPI-based REST API service (`horse-api-8cabk`) served by Uvicorn on port `8000`.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-8cabk .
```

## Run

```bash
docker run -p 8000:8000 horse-api-8cabk
```

## Verify

Once running, the service is accessible at:

```
http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Port

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application (Uvicorn ASGI) |

## Environment Variables

No environment variables are required to run this application.

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of the image build time.

To inspect it:
```bash
docker run --rm horse-api-8cabk cat /app/VERSION
```

## Secret Handling

For production deployments on AWS, manage any future secrets using:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0` to accept connections from outside the container.
- Service name suffix `-8cabk` has been applied per project requirements.
