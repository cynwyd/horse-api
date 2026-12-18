# horse-api-516fr — Docker Instructions

## Overview

A FastAPI HTTP API service served by Uvicorn on port **8000**.

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Service Name:** `horse-api-516fr`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-516fr .
```

To embed a specific build timestamp in the VERSION file:

```bash
docker build --build-arg BUILD_TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ") -t horse-api-516fr .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-516fr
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

No environment variables are required to start this application. Environment variables should be injected at runtime via ECS task definitions or Kubernetes manifests.

---

## Ports

| Port | Protocol | Description                  |
|------|----------|------------------------------|
| 8000 | HTTP     | FastAPI API served by Uvicorn |

---

## Security Notes

- The container runs as a non-root user (`appuser`).
- No secrets or credentials are baked into the image.
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
