# Docker Build & Run Instructions — horse-api-0ptdb

## Overview

A lightweight FastAPI REST API served by Uvicorn on port `8000`.

- **Language:** Python 3.9
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Exposed Port:** `8000`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-0ptdb .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-0ptdb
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

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-0ptdb cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start this application. All runtime configuration (if added in future) should be injected via ECS task definitions or Kubernetes ConfigMaps/Secrets.

---

## Secret Handling

For any future secrets (API keys, database credentials, etc.), use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
