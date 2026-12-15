# horse-api-uf0zw — Docker Build & Run Guide

This document describes how to build and run the `horse-api-uf0zw` Docker image standalone, outside the automated pipeline.

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

The Docker build context is the root of the extracted source directory (the same directory containing the `Dockerfile`).

```bash
# From the root of the extracted source archive:
docker build -t horse-api-uf0zw .
```

---

## Run

```bash
docker run --rm -p 8000:8000 horse-api-uf0zw
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

| Method | Path | Expected Response |
|--------|------|-------------------|
| GET    | `/`  | `200 OK`          |

Example:
```bash
curl http://localhost:8000/
# {"status":"healthy","message":"Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to start the application. The service is fully self-contained.

---

## Application Details

| Property        | Value                          |
|-----------------|--------------------------------|
| **Service Name**| `horse-api-uf0zw`              |
| **Language**    | Python 3.9                     |
| **Framework**   | FastAPI 0.111.0                |
| **ASGI Server** | Uvicorn 0.30.1                 |
| **Port**        | 8000                           |
| **User**        | `appuser` (non-root)           |
| **Base Image**  | `public.ecr.aws/amazonlinux/amazonlinux:2023` |

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:

- **ECS:** [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

Never hardcode secrets in the Dockerfile or source code.
