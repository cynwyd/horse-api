# Docker Instructions — horse-api-9gcaw

## Overview

A FastAPI HTTP API service running on Python 3 with Uvicorn as the ASGI server.

- **Framework:** FastAPI 0.111.0
- **Server:** Uvicorn 0.30.1
- **Port:** 8000
- **Health Check:** `GET /` → `{"status": "healthy", "message": "Hello from inside the container!"}`
- **VERSION file:** `/app/VERSION` — contains the UTC timestamp of the image build

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-9gcaw .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-9gcaw
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Environment Variables

No environment variables are required to start the application. All configuration is handled via ECS task definitions or Kubernetes manifests in production.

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

## Notes

- The container runs as a non-root user (`appuser`) for security.
- The `/app/VERSION` file inside the container contains the UTC build timestamp.
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
