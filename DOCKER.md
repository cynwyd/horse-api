# Docker Build and Run Instructions

## Overview

**Service name:** `horse-api-uu6bq`  
**Language:** Python 3  
**Framework:** FastAPI (served by uvicorn)  
**Port:** `8000`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-uu6bq .
```

## Run

```bash
docker run -p 8000:8000 horse-api-uu6bq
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

The Docker image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built. To inspect it:

```bash
docker run --rm horse-api-uu6bq cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. All configuration is handled at runtime via ECS task definitions or Kubernetes manifests.

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
