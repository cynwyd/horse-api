# Docker instructions for horse-api

FastAPI application served by Uvicorn on port 8000.

## Build

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the application:

```
curl http://localhost:8000/
```

The expected response is `{"status":"healthy","message":"Hello from inside the container!"}`.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The app runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- The image contains `/app/VERSION`, which holds the UTC build timestamp.
  Read it with `docker run --rm horse-api cat /app/VERSION`.
- Service name: `api-ftgdd`.
- Health check endpoint: `GET /`, which returns HTTP 200.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If you add any, store them in AWS Secrets Manager.
Inject them into [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) task definitions or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) workloads.
Do not bake them into the image.
