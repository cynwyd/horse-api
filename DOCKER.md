# horse-api — Docker Build & Run Guide

## Overview

A minimal Python FastAPI service exposing a health/status endpoint, served by Uvicorn on port **8000**.

A `VERSION` file containing the UTC build timestamp is written to `/app/VERSION` at image build time.

---

## Prerequisites

- Docker installed and running
- Access to the public Amazon ECR registry (`public.ecr.aws`)

---

## Build

Run the following command from the **root of the extracted source directory** (where the `Dockerfile` is located):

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
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Inspect the VERSION file

```bash
docker run --rm horse-api cat /app/VERSION
```

This prints the UTC timestamp recorded at image build time (e.g. `2024-12-14T16:35:00Z`).

---

## Environment Variables

No environment variables are required to start this application.

---

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application (Uvicorn ASGI) |

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:

- **ECS:** [AWS Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager / KMS for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
