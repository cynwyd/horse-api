# Docker Instructions — horse-api-3pktn

## Overview

This is a FastAPI application served by Uvicorn on port **8000**.

A `VERSION` file is generated at build time containing the UTC timestamp of when the image was built, stored at `/app/VERSION` inside the container.

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-3pktn .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-3pktn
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

## View VERSION File

```bash
docker run --rm horse-api-3pktn cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application.

---

## Secrets Management

For production deployments, use:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Port

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI application served by Uvicorn |
