# Docker Instructions — horse-api-t4g4z

## Overview

A lightweight FastAPI HTTP API service running on Python 3 with uvicorn.

| Attribute        | Value                          |
|------------------|-------------------------------|
| **Service Name** | horse-api-t4g4z               |
| **Language**     | Python 3                      |
| **Framework**    | FastAPI 0.111.0               |
| **ASGI Server**  | Uvicorn 0.30.1                |
| **Port**         | 8000 (HTTP)                   |
| **Health Check** | `GET /` → HTTP 200            |

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-t4g4z .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-t4g4z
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

## Secrets Management

If secrets are introduced in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager integration with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## VERSION

The `VERSION` file in the repository root contains the build timestamp.
