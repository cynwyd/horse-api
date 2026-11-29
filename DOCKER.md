# Docker Instructions — horse-api-uh4au

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn as the ASGI server.
The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-uh4au .
```

## Run

```bash
docker run -p 8000:8000 horse-api-uh4au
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

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application via uvicorn    |

## Environment Variables

No environment variables are required to start the application. Additional configuration
can be injected at runtime via environment variables as needed.

## Secrets Management

For production deployments, use:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## VERSION File

The image contains a `/app/VERSION` file with the UTC build timestamp:

```bash
docker run --rm horse-api-uh4au cat /app/VERSION
```

## Notes

- The application runs as a non-root user (`appuser`) for security.
- `index.js` was not found in this repository; the hostname update instruction was not applicable.
