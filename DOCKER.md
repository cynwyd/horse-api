# Docker Instructions — horse-api-ne0da

## Overview

A FastAPI HTTP API service served by uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **Service name:** `horse-api-ne0da`
- **Exposed port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → HTTP 200

---

## Build

Run the following command from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-ne0da .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-ne0da
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
# Expected response: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-ne0da cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application. All configuration is self-contained.

---

## Secret Handling

If secrets are introduced in future versions, use:
- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
