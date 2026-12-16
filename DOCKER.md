# Docker Instructions — horse-api-t2dbo

## Overview

A FastAPI-based REST API service running on Python 3 with Uvicorn as the ASGI server.

- **Service name:** `horse-api-t2dbo`
- **Port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → returns `{"status": "healthy", "message": "Hello from inside the container!"}`
- **VERSION file:** `/app/VERSION` — contains the build timestamp (UTC ISO 8601)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-t2dbo .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-t2dbo
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Environment Variables

No environment variables are required to start the application. All runtime configuration can be injected via ECS task definitions or Kubernetes manifests.

---

## Secret Handling

For production deployments, manage secrets using:

- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Health Check

| Property | Value |
|---|---|
| Path | `GET /` |
| Expected HTTP code | `200` |
| Protocol | HTTP |

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- Uvicorn logs are written to stdout/stderr — fully compatible with ECS CloudWatch Logs and Kubernetes log aggregation.
- The `VERSION` file at `/app/VERSION` contains the UTC timestamp of when the image was built.
