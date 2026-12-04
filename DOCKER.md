# Docker Instructions — horse-api-nn6p3

## Overview

A FastAPI HTTP API service served by uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **Service name:** `horse-api-nn6p3`

---

## Build

Run the following from the root of the extracted source directory:

```bash
docker build -t horse-api-nn6p3 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-nn6p3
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

## Environment Variables

No environment variables are required for this application.

---

## VERSION File

The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp.

```bash
docker run --rm horse-api-nn6p3 cat /app/VERSION
```

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
