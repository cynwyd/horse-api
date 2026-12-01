# Docker Instructions — horse-api-ly59b

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn as the ASGI server.
The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-ly59b .
```

## Run

```bash
docker run -p 8000:8000 horse-api-ly59b
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Health Check

```
GET /
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application via Uvicorn    |

## Environment Variables

No environment variables are required to run this application.

## VERSION File

The image contains a `/app/VERSION` file with the UTC timestamp of when the image was built.

To inspect it:
```bash
docker run --rm horse-api-ly59b cat /app/VERSION
```

## Secret Handling

For production deployments, manage any future secrets using:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
