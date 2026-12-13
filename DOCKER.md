# Docker Instructions — horse-api-99r0i

## Overview

A FastAPI-based REST API service running on Python 3 with uvicorn as the ASGI server.

- **Framework:** FastAPI
- **Server:** Uvicorn
- **Port:** `8000`
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-99r0i .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-99r0i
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

A `VERSION` file is embedded in the image at `/app/VERSION` containing the build timestamp in ISO 8601 UTC format (e.g., `2024-01-15T10:30:00Z`). To inspect it:

```bash
docker run --rm horse-api-99r0i cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. The service is fully self-contained.

---

## Secret Handling

If secrets are needed in future iterations, use the following managed secret approaches:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
