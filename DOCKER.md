# Docker Instructions — horse-api-3mgbm

## Overview

A FastAPI-based REST API served by uvicorn on port `8000`.

- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Language:** Python 3
- **Framework:** FastAPI
- **Port:** `8000`
- **Service Name:** `horse-api-3mgbm`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-3mgbm .
```

## Run

```bash
docker run -p 8000:8000 horse-api-3mgbm
```

## Verify

```bash
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the UTC timestamp of the image build. To inspect it:

```bash
docker run --rm horse-api-3mgbm cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

## Secret Handling

If secrets are needed in future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
