# Docker Instructions for horse-api-gx4ec

FastAPI service served by Uvicorn on port 8000.

## Build

The build context is the root of the extracted source directory (application location `.`).

```
# From the root of the extracted source archive:
docker build -t horse-api-gx4ec .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-gx4ec
```

Test:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The application runs as the non-root user `appuser`.
- The server binds to `0.0.0.0:8000`.
- `/app/VERSION` contains the UTC build timestamp.
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of hardcoding them.
