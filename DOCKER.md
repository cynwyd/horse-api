# Docker Instructions

This is a FastAPI application served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory, which is the directory that contains `Dockerfile`.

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

The response is `{"status":"healthy","message":"Hello from inside the container!"}`.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`, with Python 3.
- The container runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`, so the service is reachable from outside the container.
- Health check endpoint: `GET /`, which returns HTTP 200.
- A `VERSION` file with the build timestamp (UTC) is written to `/app/VERSION` during the image build.
  To read it, run `docker run --rm horse-api cat /app/VERSION`.

## Environment variables

The application doesn't require any environment variables.

## Secrets

The application doesn't use any secrets. If you add secrets later, don't bake them into the image.
Use [ECS secrets from AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html).
On EKS, use [Kubernetes secrets with Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
