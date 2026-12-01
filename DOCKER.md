# Docker Build and Run Instructions

## Overview

**Service name:** `horse-api-sstox`  
**Language:** Python 3  
**Framework:** FastAPI (served by Uvicorn)  
**Port:** `8000`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-sstox .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-sstox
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

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp (UTC ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-sstox cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. All configuration is self-contained.

For production deployments on ECS or EKS, any future secrets or credentials should be injected via:
- **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Image Labels

| Label | Value |
|---|---|
| `service-name` | `horse-api-sstox` |
