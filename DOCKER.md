# Docker Instructions — horse-api-5eiel

## Overview

A FastAPI-based REST API served by Uvicorn on port `8000`.  
The image is built on Amazon Linux 2023 and runs as a non-root user (`appuser`).  
A `VERSION` file containing the build timestamp (UTC) is embedded at `/app/VERSION`.

---

## Build

Run the following command from the **root of the extracted source directory**:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-5eiel .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-5eiel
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

No environment variables are required to start the application.

---

## Ports

| Port | Protocol | Description              |
|------|----------|--------------------------|
| 8000 | HTTP     | FastAPI application port |

---

## Secrets Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## VERSION File

The image contains a `/app/VERSION` file with the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-5eiel cat /app/VERSION
```
