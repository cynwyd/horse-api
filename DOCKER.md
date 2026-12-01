# Docker Instructions — horse-api-9ny09

## Overview

A FastAPI HTTP API service served by Uvicorn, running on port **8000**.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Service Name:** horse-api-9ny09
- **Exposed Port:** 8000

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-9ny09 .
```

To embed a specific build timestamp in the VERSION file:

```bash
docker build --build-arg BUILD_TIMESTAMP=$(date -u +%Y%m%dT%H%M%SZ) -t horse-api-9ny09 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-9ny09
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

The image includes a `/app/VERSION` file containing the build timestamp (UTC). To inspect it:

```bash
docker run --rm horse-api-9ny09 cat /app/VERSION
```

---

## Environment Variables

No required environment variables. The application runs with defaults out of the box.

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- No secrets or credentials are embedded in the image.
- For production deployments, manage any future secrets via:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
