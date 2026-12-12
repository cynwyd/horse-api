# Docker Build and Run Instructions — horse-api-49iam

## Overview

A FastAPI-based REST API service served via uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **Service Name:** `horse-api-49iam`
- **Exposed Port:** `8000`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-49iam .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-49iam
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

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC build timestamp (ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-49iam cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application.

---

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
