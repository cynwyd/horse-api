# Docker Instructions — horse-api-fc3nt

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn.

| Property | Value |
|---|---|
| **Service Name** | `horse-api-fc3nt` |
| **Language** | Python 3 |
| **Framework** | FastAPI |
| **Server** | Uvicorn |
| **Port** | `8000` |
| **Health Check** | `GET /` → `200 OK` |

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-fc3nt .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-fc3nt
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

The Docker image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built.

```bash
docker run --rm horse-api-fc3nt cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to start this application.

---

## Secret Handling

For production deployments, use:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
