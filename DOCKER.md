# Docker Instructions — horse-api-layjt

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn.

- **Service name:** `horse-api-layjt`
- **Port:** `8000`
- **Health check:** `GET /` → `200 OK`
- **VERSION file:** `/app/VERSION` (contains the build timestamp in ISO 8601 UTC format)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-layjt .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-layjt
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}

# Check the VERSION file inside the container
docker run --rm horse-api-layjt cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application.

---

## Security Notes

- The application runs as a non-root user (`appuser`).
- No secrets or credentials are embedded in the image.
- For production deployments on ECS, use [AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject any future secrets as environment variables.
- For EKS deployments, use [AWS Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) for secret management.
