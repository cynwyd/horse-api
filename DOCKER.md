# Docker Instructions — horse-api-oxecv

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn. The service exposes a health/status endpoint on port `8000`.

A `VERSION` file is generated at build time containing the UTC timestamp of when the image was built, stored at `/app/VERSION` inside the container.

---

## Build

Build the Docker image from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-oxecv .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-oxecv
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

No environment variables are required to start this application. All runtime configuration should be injected via ECS task definitions or Kubernetes pod specs.

---

## Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI application served by uvicorn |

---

## VERSION File

The image includes a `/app/VERSION` file containing the UTC build timestamp:

```bash
docker run --rm horse-api-oxecv cat /app/VERSION
```

---

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
