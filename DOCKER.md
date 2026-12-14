# Docker Instructions — horse-api-0218c

## Overview

A lightweight FastAPI HTTP API served by Uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI 0.111.0
- **ASGI Server:** Uvicorn 0.30.1
- **Exposed Port:** `8000`
- **Service Name:** `horse-api-0218c`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-0218c .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-0218c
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

The Docker image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-0218c cat /app/VERSION
```

---

## Environment Variables

No environment variables are required for this application. All configuration is self-contained.

---

## Secret Handling

For production deployments, use the following to manage any future secrets:

- **ECS:** [Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
