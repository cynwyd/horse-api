# horse-api-p2a1d — Docker Build & Run Guide

## Overview

A lightweight FastAPI REST API served by Uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **Service name:** `horse-api-p2a1d`
- **Exposed port:** `8000` (HTTP)

---

## Prerequisites

- Docker installed and running
- Access to `public.ecr.aws` (Amazon ECR Public) to pull the base image

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-p2a1d .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-p2a1d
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

No environment variables are required to start this application. All runtime configuration can be injected via ECS task definitions or Kubernetes manifests.

---

## Secret Handling

If secrets are needed in future (e.g., API keys, database credentials), use:

- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## VERSION File

The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp:

```bash
docker run --rm horse-api-p2a1d cat /app/VERSION
```
