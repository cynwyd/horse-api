# Docker Build & Run Instructions — horse-api-hzmwm

## Overview

This is a FastAPI REST API served via Uvicorn, containerized on Amazon Linux 2023.

- **Language:** Python 3
- **Framework:** FastAPI
- **Port:** 8000
- **Service Name:** horse-api-hzmwm

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-hzmwm .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-hzmwm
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

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp (UTC).

To inspect it:
```bash
docker run --rm horse-api-hzmwm cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start the application. The following can optionally be passed at runtime:

| Variable | Description | Default |
|---|---|---|
| *(none required)* | — | — |

---

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
