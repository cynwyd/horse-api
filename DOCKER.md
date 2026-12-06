# Docker Build and Run Instructions

## Overview

**Application:** horse-api-zum9s  
**Language:** Python 3  
**Framework:** FastAPI  
**Server:** Uvicorn  
**Port:** 8000

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) for the base image

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-zum9s .
```

## Run

```bash
docker run -p 8000:8000 horse-api-zum9s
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

## Environment Variables

No environment variables are required for this application.

## VERSION File

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-zum9s cat /app/VERSION
```

## Notes

- The application runs as a non-root user (`appuser`) for security.
- For production secret handling, use:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
