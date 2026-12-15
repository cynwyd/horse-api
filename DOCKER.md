# Docker Instructions — horse-api-yoaii

## Overview

This document describes how to build and run the `horse-api-yoaii` Docker image standalone, outside the automated pipeline.

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn
- **Port:** 8000
- **Service Name:** horse-api-yoaii

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-yoaii .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-yoaii
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to run this application. The following are available for runtime configuration if needed:

| Variable | Description | Default |
|---|---|---|
| *(none currently defined)* | | |

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp.

```bash
docker run --rm horse-api-yoaii cat /app/VERSION
```

---

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- No secrets or credentials are required for this service.
- For production deployments on ECS or EKS, manage any future secrets using:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
