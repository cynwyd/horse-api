# Docker Build and Run Instructions

## Overview

**horse-api** is a Python FastAPI REST API served by uvicorn on port `8000`.

A `VERSION` file is generated at build time and placed at `/app/VERSION` inside the container. It contains the UTC timestamp of when the image was built (ISO 8601 format, e.g. `2024-12-14T19:30:42Z`).

---

## Prerequisites

- Docker installed and running
- No external dependencies required (no database, cache, or messaging service)

---

## Build

From the root of the extracted source directory:

```bash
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

To inspect the VERSION file inside the container:
```bash
docker run --rm horse-api cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application.

---

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- No secrets or credentials are required.
- For production deployments on ECS or EKS, manage any future secrets using:
  - **ECS**: [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
