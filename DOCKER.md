# Docker Instructions — horse-api-25wk3

## Overview

A FastAPI-based REST API served by Uvicorn on port **8000**.

- **Language:** Python 3
- **Framework:** FastAPI
- **Service Name:** horse-api-25wk3
- **Exposed Port:** 8000 (HTTP)
- **Health Check:** `GET /` → HTTP 200

## Build

Run the following command from the root of the extracted source directory:

```bash
docker build -t horse-api-25wk3 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-25wk3
```

## Verify

Once running, verify the service is healthy:

```bash
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-25wk3 cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. All configuration is handled at the ECS task definition or Kubernetes deployment level.

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
