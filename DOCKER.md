# Docker Instructions — horse-api-2yssv

## Overview

This is a FastAPI-based HTTP API service served by Uvicorn on port `8000`.

A `VERSION` file containing the build timestamp is included at `/app/VERSION` inside the image.

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-2yssv .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-2yssv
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

## Secrets Management

If secrets are introduced in future versions, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn listens on `0.0.0.0:8000` for container compatibility.
- The `VERSION` file at `/app/VERSION` contains the UTC timestamp of the image build.
