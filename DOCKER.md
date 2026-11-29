# horse-api — Docker Build & Run Guide

## Overview

A minimal FastAPI application served by Uvicorn on port **8000**.  
A `VERSION` file containing the UTC timestamp of the image build is embedded at `/app/VERSION`.

---

## Prerequisites

- Docker installed and running
- No external dependencies (no database, cache, or messaging service required)

---

## Build

Run the following command from the **root of the source directory** (where the `Dockerfile` is located):

```bash
# From the root of the extracted source archive:
docker build -t horse-api .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Verify

```bash
# Health check
curl http://localhost:8000/

# Expected response:
# {"status":"healthy","message":"Hello from inside the container!"}

# Inspect the VERSION file embedded at build time
docker run --rm horse-api cat /app/VERSION
# Example output: 2024-11-29T19:45:10Z
```

---

## Environment Variables

No environment variables are required to run this application.

---

## Exposed Ports

| Port | Protocol | Description                  |
|------|----------|------------------------------|
| 8000 | HTTP     | FastAPI application (Uvicorn) |

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS**: [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
