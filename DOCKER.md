# Docker Instructions — horse-api-bo4p7

## Overview

A FastAPI HTTP API service served by uvicorn on port `8000`.

- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language:** Python 3
- **Framework:** FastAPI
- **Port:** `8000`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-bo4p7 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-bo4p7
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

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of when the image was built.

To inspect it:
```bash
docker run --rm horse-api-bo4p7 cat /app/VERSION
```

## Environment Variables

No environment variables are required for this application. All configuration is provided at runtime via ECS task definitions or Kubernetes manifests.

## Secret Handling

If secrets are needed in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
