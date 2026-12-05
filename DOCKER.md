# Docker Build and Run Instructions

## Overview

This is a FastAPI application served by uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-rctm5`
- **Port:** `8000` (HTTP)
- **Health check:** `GET /` → `200 OK`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-rctm5 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-rctm5
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Environment Variables

No environment variables are required to start the application. All runtime configuration should be injected via ECS task definitions or Kubernetes manifests.

---

## VERSION File

The Docker image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-rctm5 cat /app/VERSION
```

---

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Health Check

| Property | Value |
|---|---|
| Path | `/` |
| Method | `GET` |
| Expected HTTP code | `200` |
