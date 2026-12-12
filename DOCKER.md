# horse-api-djkv1 — Docker Instructions

## Overview

A FastAPI HTTP API service served by Uvicorn, containerized on Amazon Linux 2023.

| Property       | Value                  |
|----------------|------------------------|
| Service Name   | `horse-api-djkv1`      |
| Language       | Python 3               |
| Framework      | FastAPI 0.111.0        |
| ASGI Server    | Uvicorn 0.30.1         |
| Exposed Port   | `8000`                 |
| Health Check   | `GET /` → HTTP 200     |

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-djkv1 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-djkv1
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
# Expected response: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## Environment Variables

No required environment variables. The application uses defaults.

---

## VERSION File

A `VERSION` file is written to `/app/VERSION` at image build time containing the UTC timestamp of the build:

```bash
docker run --rm horse-api-djkv1 cat /app/VERSION
# Example output: 2024-06-01T12:00:00Z
```

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- No secrets are hardcoded in the image.
- For production secret management, use:
  - **ECS**: [Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
