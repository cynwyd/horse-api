# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and the pinned dependencies from `requirements.txt` (FastAPI, Uvicorn).
- The app listens on `0.0.0.0:8000` and runs as the non-root user `appuser`.
- A `VERSION` file containing the UTC build timestamp is created at `/app/VERSION`. To read it, run `docker run --rm horse-api cat /app/VERSION`.
- Health check path: `/` (HTTP 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If you add secrets later, use AWS Secrets Manager with Amazon ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or Amazon EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake them into the image.
