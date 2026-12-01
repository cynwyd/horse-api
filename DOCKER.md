# Docker Instructions — horse-api-upp6i

## Overview

This is a Python FastAPI application served by Uvicorn on port **8000**.

A `VERSION` file containing the build timestamp is included in the image at `/app/VERSION`.

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-upp6i .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-upp6i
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

No environment variables are required to start the application. If needed in the future, pass them via:

```bash
docker run -p 8000:8000 -e MY_VAR=value horse-api-upp6i
```

For production deployments on ECS or EKS, manage secrets using:
- **ECS**: [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Image Details

| Property       | Value                                      |
|----------------|--------------------------------------------|
| Base Image     | `public.ecr.aws/amazonlinux/amazonlinux:2023` |
| Language       | Python 3.9                                 |
| Framework      | FastAPI 0.111.0                            |
| ASGI Server    | Uvicorn 0.30.1                             |
| Exposed Port   | 8000 (HTTP)                                |
| Run User       | `appuser` (non-root)                       |
| VERSION file   | `/app/VERSION` (build timestamp)           |
