# Docker Instructions — horse-api-6a5b6

## Overview

A FastAPI HTTP API service running on Python 3 with uvicorn, served on port **8000**.

## Prerequisites

- Docker installed and running

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-6a5b6 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-6a5b6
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

The image includes a `/app/VERSION` file containing the build timestamp (UTC ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-6a5b6 cat /app/VERSION
```

## Environment Variables

No environment variables are required to start the application. Future configuration can be passed via `-e` flags or an ECS task definition.

## Secret Handling

For production deployments, manage secrets using:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Exposed Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI application served by uvicorn |

## Service Name

`horse-api-6a5b6`
