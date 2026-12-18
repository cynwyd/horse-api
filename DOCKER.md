# Docker Instructions — horse-api-wlsz4

## Overview

This is a FastAPI-based REST API containerized with Amazon Linux 2023.

- **Service name:** `horse-api-wlsz4`
- **Language:** Python 3
- **Framework:** FastAPI + Uvicorn
- **Port:** `8000` (HTTP)
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-wlsz4 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-wlsz4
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

## Health Check

- **Path:** `GET /`
- **Expected HTTP status:** `200`

## VERSION File

The Docker image includes a `/app/VERSION` file containing the build timestamp (UTC ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-wlsz4 cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. All configuration is self-contained.

## Secret Handling

For production deployments, use the following to manage secrets:

- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
