# Docker Instructions — horse-api-r6nui

## Overview

This document describes how to build and run the `horse-api-r6nui` Docker image standalone, outside the automated pipeline.

- **Language:** Python 3
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Exposed Port:** `8000` (HTTP)
- **Service Name:** `horse-api-r6nui`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-r6nui .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-r6nui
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

A `VERSION` file is included in the image at `/app/VERSION`. It contains the UTC timestamp of when the image was built.

To inspect it:
```bash
docker run --rm horse-api-r6nui cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. All configuration is self-contained.

---

## Secret Handling

For production deployments, use the following AWS-managed secret injection mechanisms:
- **ECS:** [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0:8000` to accept connections from all interfaces inside the container.
