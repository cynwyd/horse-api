# Docker Instructions — horse-api-i952p

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-i952p`
- **Exposed port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → HTTP 200
- **VERSION file:** `/app/VERSION` — contains the UTC timestamp of the image build

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-i952p .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-i952p
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

Check the VERSION file inside the container:

```bash
docker run --rm horse-api-i952p cat /app/VERSION
```

---

## Environment Variables

| Variable | Description | Default |
|---|---|---|
| `SERVICE_NAME` | Service identifier with required suffix | `horse-api-i952p` |

No additional environment variables are required for the application to start.

---

## Secret Handling

For production deployments, manage any secrets via:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
