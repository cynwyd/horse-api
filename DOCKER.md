# Docker Instructions — horse-api-003fu

## Overview

A FastAPI-based HTTP API served by Uvicorn on port 8000.

- **Service name:** `horse-api-003fu`
- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Exposed port:** `8000`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-003fu .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-003fu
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

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-003fu cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application. The following can be provided at runtime via ECS task definitions or Kubernetes manifests:

| Variable | Description | Default |
|---|---|---|
| *(none required)* | — | — |

---

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
