# Docker Instructions — horse-api-31wip

## Overview

A minimal FastAPI HTTP API served by Uvicorn on port `8000`.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Service Name:** `horse-api-31wip`
- **Exposed Port:** `8000`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-31wip .
```

## Run

```bash
docker run -p 8000:8000 horse-api-31wip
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

A `VERSION` file is created at `/app/VERSION` during the Docker build, containing the UTC timestamp of when the image was built.

To inspect it:

```bash
docker run --rm horse-api-31wip cat /app/VERSION
```

## Environment Variables

No environment variables are required to start this application. All configuration is self-contained.

## Secret Handling

For production deployments, use the following to manage secrets:

- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
