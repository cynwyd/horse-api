# Docker Instructions — horse-api-t3z0n

## Overview

A FastAPI HTTP API service served by Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-t3z0n`
- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Port:** `8000`
- **Health check:** `GET /` → HTTP 200

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-t3z0n .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-t3z0n
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## VERSION File

A `VERSION` file containing the UTC build timestamp is included at `/app/VERSION` inside the image.

```bash
docker run --rm horse-api-t3z0n cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application. All configuration is handled via ECS task definitions or Kubernetes manifests in the deployment pipeline.

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
