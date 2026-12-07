# Docker Instructions — horse-api-3k26k

## Overview

This is a Python FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-3k26k`
- **Port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → `200 OK`
- **VERSION file:** `/app/VERSION` — contains the UTC timestamp of the image build

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-3k26k .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-3k26k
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

Check the VERSION file inside the container:
```bash
docker run --rm horse-api-3k26k cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application. All runtime configuration is provided via ECS task definitions or Kubernetes manifests.

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
