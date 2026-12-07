# horse-api — Docker Build & Run Guide

## Overview

A minimal FastAPI application served by Uvicorn on port **8000**.  
A `VERSION` file containing the build timestamp (UTC ISO-8601) is written to `/app/VERSION` at image build time.

---

## Prerequisites

- Docker installed and running
- Internet access to pull the base image (`public.ecr.aws/amazonlinux/amazonlinux:2023`) and Python packages

---

## Build

Run the following command from the **root of the extracted source directory** (the directory containing `Dockerfile`, `main.py`, and `requirements.txt`):

```bash
# From the root of the extracted source archive:
docker build -t horse-api .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
# Health / status check
curl http://localhost:8000/

# Expected response:
# {"status":"healthy","message":"Hello from inside the container!"}

# Inspect the VERSION file
docker run --rm horse-api cat /app/VERSION
# Example output: 2024-06-10T14:32:05Z
```

---

## Environment Variables

No environment variables are required to start the application.

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- No secrets or credentials are embedded in the image.
- For production deployments on ECS, manage any future secrets via [AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html).
- For EKS deployments, use [AWS Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
