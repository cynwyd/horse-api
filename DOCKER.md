# horse-api-luyom — Docker Instructions

## Overview

A FastAPI-based HTTP API service running on Python 3.9 with Uvicorn as the ASGI server.

- **Service name:** `horse-api-luyom`
- **Port:** `8000`
- **Health check:** `GET /` → HTTP 200

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-luyom .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-luyom
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to start the application. All runtime configuration can be injected via environment variables at container startup.

---

## Secret Handling

For production deployments, use the following AWS-native secret management approaches:

- **ECS:** Inject secrets via [AWS Secrets Manager integration in ECS task definitions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** Use [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Files

| File | Description |
|---|---|
| `Dockerfile` | Container build instructions |
| `.dockerignore` | Files excluded from the build context |
| `VERSION` | Build timestamp |
| `main.py` | FastAPI application entry point |
| `requirements.txt` | Python dependencies |
