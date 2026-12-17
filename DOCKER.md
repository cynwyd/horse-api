# Docker Instructions — horse-api-74f93

## Overview

A FastAPI HTTP API service served by Uvicorn on port **8000**.

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Service Name:** `horse-api-74f93`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-74f93 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-74f93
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

No environment variables are required for this application. All configuration is self-contained.

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp.

---

## Ports

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI application port |

---

## Secret Handling

For production deployments, use AWS Secrets Manager to inject any future secrets as environment variables:

- **ECS:** [Using Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Using Secrets Manager with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
