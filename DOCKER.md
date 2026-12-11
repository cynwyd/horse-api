# Docker Build and Run Instructions

## Overview

**Service name:** `horse-api-0d6tl`  
**Language:** Python 3  
**Framework:** FastAPI (served by Uvicorn)  
**Port:** `8000` (HTTP)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-0d6tl .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-0d6tl
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

| Property | Value |
|---|---|
| Path | `/` |
| Method | `GET` |
| Expected HTTP Code | `200` |

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of the image build time.

```bash
docker run --rm horse-api-0d6tl cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application.

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- For production deployments on ECS, use [AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject any sensitive configuration.
- For EKS deployments, use [AWS Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) for secret management.
