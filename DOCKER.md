# Docker Instructions — horse-api-kcqjv

## Overview

A lightweight FastAPI REST API served by Uvicorn on port `8000`.

## Build

```bash
# From the root of the extracted source directory:
docker build -t horse-api-kcqjv .
```

## Run

```bash
docker run -p 8000:8000 horse-api-kcqjv
```

## Verify

```bash
curl http://localhost:8000/
# Expected response:
# {"status":"healthy","message":"Hello from inside the container!"}
```

## Check VERSION file

```bash
docker run --rm horse-api-kcqjv cat /app/VERSION
```

## Environment Variables

No environment variables are required for this application to start. The following runtime parameters are baked into the container startup command:

| Parameter | Value | Description |
|-----------|-------|-------------|
| `--host`  | `0.0.0.0` | Binds to all interfaces for container compatibility |
| `--port`  | `8000`    | HTTP port exposed by the container |

## Exposed Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI application served by Uvicorn |

## Health Check

| Property | Value |
|----------|-------|
| Path     | `/`   |
| Method   | GET   |
| Expected HTTP Status | `200` |

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS**: [Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
