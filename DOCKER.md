# Docker Instructions — horse-api-vlrnz

## Overview

This is a FastAPI-based HTTP API service served by Uvicorn on port `8000`.
The Docker image is built on Amazon Linux 2023 and runs as a non-root user (`appuser`).
A `VERSION` file containing the build timestamp (UTC) is embedded at `/app/VERSION`.

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-vlrnz .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-vlrnz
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

The image includes a `/app/VERSION` file containing the UTC timestamp of the build:

```bash
docker run --rm horse-api-vlrnz cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application. All configuration is handled at runtime via ECS task definitions or Kubernetes manifests.

---

## Secret Handling

For production deployments, manage any secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Port Reference

| Port | Protocol | Description                  |
|------|----------|------------------------------|
| 8000 | HTTP     | FastAPI application (Uvicorn)|
