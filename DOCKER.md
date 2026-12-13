# Docker Instructions — horse-api-58r57

## Overview

This is a FastAPI application served by uvicorn on port **8000**.  
The image runs as a non-root user (`appuser`) and includes a `VERSION` file stamped with the build timestamp.

---

## Build

Run the following command from the **root of the extracted source directory**:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-58r57 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-58r57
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

## Environment Variables

No environment variables are required to start the application. The following may be configured at runtime via ECS task definitions or Kubernetes manifests:

| Variable | Description | Default |
|---|---|---|
| *(none currently required)* | | |

---

## Secrets Handling

For production deployments, manage any future secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Image Details

| Property | Value |
|---|---|
| **Service Name** | `horse-api-58r57` |
| **Base Image** | `public.ecr.aws/amazonlinux/amazonlinux:2023` |
| **Language** | Python 3.9 |
| **Framework** | FastAPI 0.111.0 |
| **ASGI Server** | uvicorn 0.30.1 |
| **Exposed Port** | 8000 (HTTP) |
| **Run User** | `appuser` (non-root) |
| **VERSION file** | `/app/VERSION` — UTC timestamp written at build time |
