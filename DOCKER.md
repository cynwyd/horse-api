# Docker Instructions — horse-api-f6abt

## Overview

| Property | Value |
|---|---|
| **Service Name** | `horse-api-f6abt` |
| **Language** | Python 3 |
| **Framework** | FastAPI 0.111.0 |
| **ASGI Server** | Uvicorn 0.30.1 |
| **Exposed Port** | `8000` (HTTP) |
| **Health Check** | `GET /` → `200 OK` |

---

## Build

The build context must be the root of the extracted source directory (where `Dockerfile`, `main.py`, `requirements.txt`, and `VERSION` reside).

```bash
# From the root of the extracted source archive:
docker build -t horse-api-f6abt .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-f6abt
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected response:
# {"status":"healthy","message":"Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to start this application.

---

## Secrets Management

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The `VERSION` file contains the build timestamp and is included in the image at `/app/VERSION`.
- The application runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0:8000` to accept connections from all interfaces inside the container.
