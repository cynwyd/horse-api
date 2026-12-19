# Docker Instructions

## Build

The build context must be the root of the extracted source directory (where `Dockerfile` and `main.py` are located).

```
# From the root of the extracted source archive:
docker build -t api-fpcw6 .
```

## Run

```
docker run --rm -p 8000:8000 api-fpcw6
```

Test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- The application runs as the non-root user `appuser`.
- Uvicorn listens on `0.0.0.0:8000`.
- A `VERSION` file containing the UTC build timestamp is stored at `/app/VERSION`:
  ```
  docker run --rm api-fpcw6 cat /app/VERSION
  ```
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
