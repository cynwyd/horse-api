# horse-api-l2uzd - Docker Instructions

FastAPI service served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-l2uzd .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-l2uzd
```

Test the service:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The container runs as the non-root user `appuser`.
- The server binds to `0.0.0.0:8000`.
- `/app/VERSION` contains the UTC build timestamp:
  ```
  docker run --rm horse-api-l2uzd cat /app/VERSION
  ```
- Health check endpoint: `GET /` (returns HTTP 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use
[AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
(Secrets Manager or KMS encryption) instead of hardcoding them.
