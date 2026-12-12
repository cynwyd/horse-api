# Docker Instructions — horse-api-71akf

## Overview

A FastAPI application served by Uvicorn, containerized on Amazon Linux 2023.

| Property       | Value                  |
|----------------|------------------------|
| Language       | Python 3               |
| Framework      | FastAPI                |
| Server         | Uvicorn (ASGI)         |
| Port           | 8000                   |
| Service Label  | `horse-api-71akf`      |

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-71akf .
```

## Run

```bash
docker run -p 8000:8000 horse-api-71akf
```

The API will be available at: http://localhost:8000

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of the image build time.

To inspect it:
```bash
docker run --rm horse-api-71akf cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. Any future configuration should be injected at runtime via ECS task definitions or Kubernetes manifests — do **not** hardcode values in the Dockerfile.

## Secret Handling

For sensitive configuration values, use:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
