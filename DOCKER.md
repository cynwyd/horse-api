# Docker Instructions — horse-api-au7mb

## Overview

A FastAPI HTTP API service served by Uvicorn, containerized on Amazon Linux 2023.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Port:** `8000`
- **Service Name:** `horse-api-au7mb`

---

## Build

Build the image from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-au7mb .
```

To embed a specific build timestamp in the VERSION file:

```bash
docker build -t horse-api-au7mb --build-arg BUILD_TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ") .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-au7mb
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

No environment variables are required to run this application. All configuration is handled at startup.

---

## VERSION File

The image includes a `/app/VERSION` file containing the build timestamp (UTC ISO 8601 format).

To inspect it:

```bash
docker run --rm horse-api-au7mb cat /app/VERSION
```

---

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- No secrets or credentials are embedded in the image.
- For production deployments on ECS or EKS, manage any future secrets using:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
