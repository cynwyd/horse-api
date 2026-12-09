# Docker Instructions — horse-api-v060m

## Overview

A minimal FastAPI HTTP API served by uvicorn. The service exposes a single `GET /` health endpoint.

| Property | Value |
|---|---|
| **Service Name** | `horse-api-v060m` |
| **Language** | Python 3.9 |
| **Framework** | FastAPI 0.111.0 |
| **ASGI Server** | Uvicorn 0.30.1 |
| **Exposed Port** | `8000` (HTTP) |
| **Health Check** | `GET /` → `200 OK` |
| **Run As** | `appuser` (non-root) |

## Build

Build the image from the **root of the extracted source directory**:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-v060m .
```

## Run

```bash
docker run -p 8000:8000 horse-api-v060m
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Health Check

```bash
curl http://localhost:8000/
# Expected response: {"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of the image build:

```bash
docker run --rm horse-api-v060m cat /app/VERSION
```

## Environment Variables

No environment variables are required to start the application. The following can be overridden at runtime via ECS task definition or Kubernetes pod spec:

| Variable | Description | Default |
|---|---|---|
| *(none required)* | — | — |

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Notes

- The container runs as non-root user `appuser` for security.
- Uvicorn binds to `0.0.0.0:8000` to accept connections from all interfaces.
- Logs are written to stdout — compatible with CloudWatch Logs and ECS log drivers.
