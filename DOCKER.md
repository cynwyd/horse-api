# Docker Instructions — horse-api-a3iha

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn.

- **Service name:** `horse-api-a3iha`
- **Port:** `8000`
- **Health check:** `GET /` → `200 OK`
- **VERSION file:** `/app/VERSION` (contains UTC build timestamp)

---

## Build

Run the following command from the root of the extracted source directory:

```bash
docker build -t horse-api-a3iha .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-a3iha
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

Check the VERSION file inside the container:

```bash
docker run --rm horse-api-a3iha cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application.

---

## Secret Handling

If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
