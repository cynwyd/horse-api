# Docker Instructions — horse-api-01ue3

## Overview

A FastAPI HTTP API service served by uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **Port:** `8000`
- **Service Name:** `horse-api-01ue3`

---

## Build

Build the image from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-01ue3 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-01ue3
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

No environment variables are required to run this application.

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the UTC timestamp of the image build.

```bash
docker run --rm horse-api-01ue3 cat /app/VERSION
```

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
