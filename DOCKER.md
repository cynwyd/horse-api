# Docker Instructions — horse-api-nslv2

## Overview

A FastAPI HTTP API service running on Python 3 with uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-nslv2`
- **Port:** `8000`
- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023`
- **Health check:** `GET /` → HTTP 200

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-nslv2 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-nslv2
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

A `VERSION` file is baked into the image at `/app/VERSION` containing the UTC timestamp of the image build:

```bash
docker run --rm horse-api-nslv2 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application.

For production deployments on ECS or EKS, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0:8000` to accept connections from all interfaces inside the container.
- Logs are written to stdout, making them fully compatible with ECS/CloudWatch log collection.
