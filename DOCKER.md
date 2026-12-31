# Docker Instructions for horse-api-7vrwv

FastAPI application served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-7vrwv .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-7vrwv
```

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The application runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- A `VERSION` file containing the UTC build timestamp is included at `/app/VERSION`.
- Health check endpoint: `GET /` (HTTP 200).
- Service name: `horse-api-7vrwv`.

## Environment variables

None required.

## Secrets

The application does not use any secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
