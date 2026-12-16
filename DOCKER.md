# Docker Instructions — horse-api-xgwoz

## Overview

A FastAPI HTTP API service served by uvicorn, running on port **8000**.

- **Language:** Python 3
- **Framework:** FastAPI
- **Service Name:** horse-api-xgwoz
- **Exposed Port:** 8000 (HTTP)
- **Health Check:** `GET /` → HTTP 200

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-xgwoz .
```

## Run

```bash
docker run -p 8000:8000 horse-api-xgwoz
```

## Verify

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of the image build. To inspect it:

```bash
docker run --rm horse-api-xgwoz cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

## Secret Handling

If secrets are needed in the future, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
