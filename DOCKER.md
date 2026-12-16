# Docker Instructions — horse-api-v2d6k

## Overview

This is a Python FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.

- **Service Name:** `horse-api-v2d6k`
- **Port:** `8000`
- **Base Image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Runtime User:** `appuser` (non-root)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-v2d6k .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-v2d6k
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

No environment variables are required to start this application. If needed in future, they can be passed at runtime:

```bash
docker run -p 8000:8000 -e MY_VAR=value horse-api-v2d6k
```

For production deployments on ECS or EKS, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## VERSION File

A `VERSION` file containing the build timestamp (UTC) is embedded at `/app/VERSION` inside the image.

```bash
docker run --rm horse-api-v2d6k cat /app/VERSION
```

---

## Notes

- The `index.js` hostname update instruction was noted but could not be applied — this repository contains no `index.js` file. The application is Python/FastAPI-based and Uvicorn is configured to bind to `0.0.0.0:8000` directly in the `CMD`.
