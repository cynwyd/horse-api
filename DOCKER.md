# horse-api — Docker Build & Run Instructions

## Overview

A minimal FastAPI application served by Uvicorn on port `8000`.  
A `VERSION` file containing the UTC build timestamp is embedded in the image at `/app/VERSION`.

---

## Prerequisites

- Docker installed and running
- Internet access to pull the base image (`public.ecr.aws/amazonlinux/amazonlinux:2023`) and Python packages

---

## Build

Run the following command from the **root of the extracted source directory** (the directory containing `main.py`, `requirements.txt`, and `Dockerfile`):

```bash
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
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

### Check the VERSION file

```bash
docker run --rm horse-api cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start this application.

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- For production secret handling, use:
  - **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
