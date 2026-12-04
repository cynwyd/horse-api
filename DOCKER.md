# Docker Instructions — horse-api-j6k10

## Overview

A FastAPI-based HTTP service served via Uvicorn. The application exposes a single `GET /` endpoint returning a health/status JSON response.

- **Language:** Python 3.9
- **Framework:** FastAPI `0.111.0` + Uvicorn `0.30.1`
- **Port:** `8000`
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-j6k10 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-j6k10
```

The application will be available at: [http://localhost:8000](http://localhost:8000)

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

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of the image build time. To inspect it:

```bash
docker run --rm horse-api-j6k10 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application to start.

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- For secret management in production deployments:
  - **ECS:** Use [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** Use [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
