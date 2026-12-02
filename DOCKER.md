# Docker Build & Run Instructions — horse-api-4tyiw

## Overview

| Property | Value |
|---|---|
| **Service Name** | `horse-api-4tyiw` |
| **Language** | Python 3 |
| **Framework** | FastAPI + Uvicorn |
| **Exposed Port** | `8000` (HTTP) |
| **Health Check** | `GET /` → HTTP 200 |

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-4tyiw .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-4tyiw
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

Check the VERSION file embedded in the image:

```bash
docker run --rm horse-api-4tyiw cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start this application. All runtime configuration should be injected via ECS task definitions or Kubernetes pod specs.

---

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
