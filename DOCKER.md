# Docker Instructions — horse-api-o1nl8

## Overview

This is a FastAPI-based HTTP API service (`horse-api-o1nl8`) served by Uvicorn on port `8000`.

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-o1nl8 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-o1nl8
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

A `VERSION` file is embedded in the image at `/app/VERSION` containing the UTC timestamp of the build. To inspect it:

```bash
docker run --rm horse-api-o1nl8 cat /app/VERSION
```

## Environment Variables

No environment variables are required to run this application. All configuration is self-contained.

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Uvicorn binds to `0.0.0.0:8000` to accept connections from outside the container.
- For secret management in production, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [AWS Secrets Manager with EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
