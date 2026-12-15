# Docker Build & Run Instructions — horse-api-ak515

## Overview

A FastAPI HTTP API service served via `uvicorn` on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **Service Name:** horse-api-ak515
- **Port:** 8000
- **Health Check:** `GET /` → HTTP 200

---

## Build

Run the following from the root of the extracted source directory:

```bash
docker build -t horse-api-ak515 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-ak515
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-ak515 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application to start.

---

## Secret Handling

For production deployments, use the following to manage secrets:
- **ECS:** [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
