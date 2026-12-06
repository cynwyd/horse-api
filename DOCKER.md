# Docker Instructions — horse-api-rcw67

## Overview

This document describes how to build and run the `horse-api-rcw67` Docker image standalone, outside the automated pipeline.

- **Language:** Python 3.9
- **Framework:** FastAPI + Uvicorn
- **Port:** `8000` (HTTP)
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-rcw67 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-rcw67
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

No environment variables are required to run this application.

---

## Secret Handling

For production deployments, use the following AWS services to manage secrets:

- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Files

| File | Description |
|---|---|
| `Dockerfile` | Container build definition |
| `.dockerignore` | Files excluded from the build context |
| `VERSION` | Timestamp of the containerization build |
| `DOCKER.md` | This file |
