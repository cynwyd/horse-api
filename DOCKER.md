# Docker Build and Run Instructions

## Overview

**Service name:** `horse-api-7ex1j`  
**Language:** Python 3  
**Framework:** FastAPI (served by uvicorn)  
**Port:** `8000`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-7ex1j .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-7ex1j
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

The Docker image includes a `/app/VERSION` file containing the build timestamp (UTC ISO 8601 format). To inspect it:

```bash
docker run --rm horse-api-7ex1j cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application.

---

## Secret Handling

If secrets are needed in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
