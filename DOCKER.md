# Docker Instructions — horse-api-ezzx7

## Overview

This document describes how to build and run the `horse-api-ezzx7` Docker image standalone, outside of any automated pipeline.

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn
- **Port:** `8000`
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`

---

## Build

Run the following command from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-ezzx7 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-ezzx7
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

## VERSION File

A `VERSION` file is generated at build time containing the UTC timestamp of when the image was built. To inspect it:

```bash
docker run --rm horse-api-ezzx7 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. All configuration is handled at startup.

---

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- For production deployments, manage any secrets using:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
