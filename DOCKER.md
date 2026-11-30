# horse-api-xtsjj — Docker Instructions

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn, bound to `0.0.0.0:8000`.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-xtsjj .
```

## Run

```bash
docker run -p 8000:8000 horse-api-xtsjj
```

The API will be available at: http://localhost:8000

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Environment Variables

No environment variables are required by this application. All configuration is handled at runtime via ECS task definitions or Kubernetes manifests.

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application served by uvicorn |

## Secret Handling

No secrets are required by this application. If secrets are added in the future, use:
- **ECS**: [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## VERSION File

The `VERSION` file contains the build timestamp and is included in the image at `/app/VERSION`.
