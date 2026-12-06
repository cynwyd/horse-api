# Docker Instructions — horse-api-ublej

## Overview

This is a FastAPI application served via Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-ublej`
- **Port:** `8000` (HTTP)
- **Health check:** `GET /` → `{"status": "healthy", "message": "Hello from inside the container!"}`
- **VERSION file:** Generated at build time at `/app/VERSION` containing the UTC build timestamp

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-ublej .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-ublej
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

Check the VERSION file inside the container:
```bash
docker run --rm horse-api-ublej cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application. Additional configuration can be injected at runtime via `-e` flags or an ECS task definition.

---

## Secret Handling

For production deployments, manage secrets using:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager integration with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) (via Secrets Manager or KMS encryption)
