# Docker Instructions — horse-api-93u18

## Overview

A FastAPI REST API served by Uvicorn, containerized on Amazon Linux 2023.

- **Language:** Python 3
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Port:** 8000
- **Service Name:** horse-api-93u18

---

## Build

Run the following from the root of the extracted source directory:

```bash
docker build -t horse-api-93u18 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-93u18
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

A `VERSION` file is included in the image at `/app/VERSION` containing the UTC timestamp of the build.

To inspect it:
```bash
docker run --rm horse-api-93u18 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application to start.

---

## Secret Handling

For production deployments, use the following to manage secrets:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
