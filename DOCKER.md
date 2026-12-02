# horse-api-u5nvz — Docker Build & Run Guide

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn as the ASGI server.

| Property        | Value                          |
|-----------------|-------------------------------|
| **Service Name**| horse-api-u5nvz               |
| **Language**    | Python 3                      |
| **Framework**   | FastAPI 0.111.0               |
| **ASGI Server** | Uvicorn 0.30.1                |
| **Port**        | 8000 (HTTP)                   |
| **Health Check**| `GET /` → HTTP 200            |

---

## Build

The Docker build context must be the root of the extracted source directory.

```bash
# From the root of the extracted source archive:
docker build -t horse-api-u5nvz .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-u5nvz
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
# Expected response:
# {"status":"healthy","message":"Hello from inside the container!"}
```

---

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-u5nvz cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start this application.

---

## Secret Handling

For production deployments, use the following AWS services to manage secrets:

- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
