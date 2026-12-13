# Docker Instructions — horse-api-95rc3

## Overview

A FastAPI HTTP API service served by Uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI `0.111.0`
- **ASGI Server:** Uvicorn `0.30.1`
- **Service Name:** `horse-api-95rc3`

---

## Build

The build context must be the root of the extracted source directory.

```bash
# From the root of the extracted source archive:
docker build -t horse-api-95rc3 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-95rc3
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

| Method | Path | Expected Status |
|--------|------|-----------------|
| GET    | `/`  | `200 OK`        |

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## VERSION File

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-95rc3 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application.

For secret management in production deployments:
- **ECS:** Use [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** Use [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Exposed Ports

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI application port |
