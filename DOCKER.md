# Docker Instructions — horse-api-09pht

## Overview

A FastAPI HTTP API service served by Uvicorn, running on port `8000`.  
The service name is `horse-api-09pht`.

---

## Build

Build the Docker image from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-09pht .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-09pht
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

The application exposes a health endpoint at `/`:

```bash
curl http://localhost:8000/
# Expected response: {"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required for this application to start.

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp.

---

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- No secrets or credentials are required at runtime.
- For production deployments on ECS or EKS, manage any future secrets using:
  - **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  - **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
