# Docker Instructions — horse-api-mecw6

## Overview

This is a FastAPI application served by Uvicorn on port `8000`.

- **Service Name:** `horse-api-mecw6`
- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Port:** `8000`

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-mecw6 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-mecw6
```

## Verify

Once running, the API is accessible at:

```
http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the UTC timestamp of the image build. To inspect it:

```bash
docker run --rm horse-api-mecw6 cat /app/VERSION
```

## Environment Variables

No environment variables are required to start the application. The following can be used to override defaults at runtime:

| Variable | Description | Default |
|---|---|---|
| *(none required)* | — | — |

## Secret Handling

For production deployments, use:
- **ECS:** [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [AWS Secrets Manager or KMS encryption with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
