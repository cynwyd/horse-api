# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-g2ree .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-g2ree
```

Then open http://localhost:8000/. It returns:

```
{"status": "healthy", "message": "Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The container runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`, so it is reachable from outside the container.
- A `VERSION` file at `/app/VERSION` holds the UTC build timestamp.
  Read it with `docker run --rm horse-api-g2ree cat /app/VERSION`.
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

None are required.

## Secrets

The application has no secrets. If you add any later, inject them at runtime. On ECS, use AWS Secrets Manager (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html). On EKS, use Secrets Manager or KMS encryption (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
