# Docker Instructions — horse-api-1xsoe

## Overview

A minimal FastAPI HTTP API served by Uvicorn. The image includes a `VERSION` file stamped with the build timestamp.

- **Language:** Python 3.9
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Port:** 8000
- **Service Name:** horse-api-1xsoe

---

## Build

Run the following command from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-1xsoe .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-1xsoe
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

No environment variables are required for this application.

---

## VERSION File

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-1xsoe cat /app/VERSION
```

---

## Secret Handling

This application currently has no secrets. If secrets are added in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
