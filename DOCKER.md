# Docker Instructions — horse-api-9q1wx

## Overview

This is a FastAPI-based REST API service running on Python 3 with Uvicorn as the ASGI server.

- **Service name:** `horse-api-9q1wx`
- **Port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → `200 OK`
- **VERSION file:** `/app/VERSION` — contains the UTC timestamp of the image build

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-9q1wx .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-9q1wx
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Environment Variables

No environment variables are required to start the application. All configuration is currently embedded in the application defaults.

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

The Docker image includes a `/app/VERSION` file containing the UTC build timestamp (e.g., `2024-01-15T10:30:00Z`). To inspect it:

```bash
docker run --rm horse-api-9q1wx cat /app/VERSION
```

---

## Secret Handling

For production deployments, use the following AWS services to manage secrets:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
