# Docker Instructions — horse-api-rm6gz

## Overview

A Python FastAPI service served by Uvicorn, containerized on Amazon Linux 2023.

| Property | Value |
|---|---|
| **Service Name** | `horse-api-rm6gz` |
| **Language** | Python 3.9 |
| **Framework** | FastAPI 0.111.0 |
| **ASGI Server** | Uvicorn 0.30.1 |
| **Exposed Port** | `8000` (HTTP) |
| **Health Check** | `GET /` → HTTP 200 |

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-rm6gz .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-rm6gz
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to start the application. All configuration is provided at runtime via ECS task definitions or Kubernetes manifests.

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the UTC timestamp of the Docker build:

```bash
docker run --rm horse-api-rm6gz cat /app/VERSION
```

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
