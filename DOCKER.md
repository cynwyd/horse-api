# Docker Instructions — horse-api-b5qmz

## Overview

A FastAPI-based HTTP API service running on Python 3 with uvicorn. The image includes a `VERSION` file containing the build timestamp at `/app/VERSION`.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-b5qmz .
```

## Run

```bash
docker run -p 8000:8000 horse-api-b5qmz
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

## VERSION File

A `VERSION` file containing the UTC build timestamp is included at `/app/VERSION` inside the container. To inspect it:

```bash
docker run --rm horse-api-b5qmz cat /app/VERSION
```

## Port

| Port | Protocol | Description          |
|------|----------|----------------------|
| 8000 | HTTP     | FastAPI/uvicorn API  |

## Environment Variables

No environment variables are required to run this application.

## Notes

- The application runs as a non-root user (`appuser`) for security.
- For secret management in production, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [AWS Secrets Manager with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
