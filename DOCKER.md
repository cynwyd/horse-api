# Docker Instructions: horse-api-tdnzf

## Overview

This is a FastAPI-based HTTP API service containerized on Amazon Linux 2023.

| Property       | Value                        |
|----------------|------------------------------|
| Service Name   | `horse-api-tdnzf`            |
| Language       | Python 3.9                   |
| Framework      | FastAPI + Uvicorn            |
| Port           | `8000`                       |
| Health Check   | `GET /` → HTTP 200           |
| Run As         | `appuser` (non-root)         |

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-tdnzf .
```

## Run

```bash
docker run -p 8000:8000 horse-api-tdnzf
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

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of when the image was built.

To inspect it:
```bash
docker run --rm horse-api-tdnzf cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application.

For secret management in production deployments, use:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [AWS Secrets Manager integration with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

## Notes

- The `index.js` hostname update instruction (`127.0.0.1` → `0.0.0.0`) was not applicable — no `index.js` file exists in this repository.
- The service name label `horse-api-tdnzf` is applied as a Docker image label (`LABEL service-name="horse-api-tdnzf"`).
