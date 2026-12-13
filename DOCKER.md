# Docker Instructions — horse-api-8en18

## Overview

This document describes how to build and run the `horse-api-8en18` Docker image standalone, outside the automated pipeline.

- **Language:** Python 3
- **Framework:** FastAPI (served by uvicorn)
- **Port:** `8000`
- **Service name:** `horse-api-8en18`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-8en18 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-8en18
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

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-8en18 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start this application. All runtime configuration should be provided via ECS task definitions or Kubernetes manifests.

---

## Security Notes

- The container runs as a non-root user (`appuser`).
- No secrets or credentials are baked into the image.
- For secret management in production, use:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
