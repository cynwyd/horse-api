# horse-api-ttplu — Docker Instructions

## Overview

A FastAPI-based REST API service running on Python 3 with uvicorn as the ASGI server.

- **Service name:** `horse-api-ttplu`
- **Port:** `8000` (HTTP)
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Health check endpoint:** `GET /` → HTTP 200

---

## Build

Run the following from the root of the extracted source directory:

```bash
docker build -t horse-api-ttplu .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-ttplu
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected response: {"status":"healthy","message":"Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required for this application. All configuration is self-contained.

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- The `VERSION` file at `/app/VERSION` contains the build timestamp.
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
