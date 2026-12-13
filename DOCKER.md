# Docker Instructions — horse-api-g4idz

## Overview

A lightweight FastAPI REST API served by uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **Service Name:** horse-api-g4idz
- **Exposed Port:** `8000` (HTTP)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-g4idz .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-g4idz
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

No environment variables are required to start this application.

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp.

---

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
