# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-g0u3k .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-g0u3k
```

Then test it:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- The application runs as the non-root user `appuser`.
- Uvicorn listens on `0.0.0.0:8000`.
- A `VERSION` file containing the UTC build timestamp is at `/app/VERSION`. To check it, run `docker run --rm horse-api-g0u3k cat /app/VERSION`.
- Service name: `api-g0u3k`.

## Environment variables

The application doesn't read any environment variables, and it needs none.

## Secrets

The application has no secrets. If you add secrets later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Health check

`GET /` returns HTTP 200.
