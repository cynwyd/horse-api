# Docker Instructions — horse-api-8gje6

## Overview

This is a FastAPI-based REST API service containerized with Amazon Linux 2023.

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn
- **Port:** 8000
- **Service Name:** horse-api-8gje6

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-8gje6 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-8gje6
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

No environment variables are required to run this application. Any future configuration should be injected at runtime via ECS task definitions or Kubernetes manifests.

---

## Secret Handling

For production deployments, use the following to manage secrets:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## VERSION File

The `VERSION` file is included in the image at `/app/VERSION` and contains the build timestamp.

```bash
docker run --rm horse-api-8gje6 cat /app/VERSION
```
