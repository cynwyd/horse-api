# Docker Instructions — horse-api-whr7y

## Overview

A FastAPI HTTP API service served by Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-whr7y`
- **Language:** Python 3.9
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Port:** `8000`
- **Health check:** `GET /` → `200 OK`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-whr7y .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-whr7y
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to start the application. All configuration is handled at runtime via ECS task definitions or Kubernetes manifests.

---

## VERSION File

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-whr7y cat /app/VERSION
```

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:

- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager integration with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
