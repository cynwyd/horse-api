# Docker Instructions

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

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and FastAPI served by Uvicorn.
- Port: 8000 (HTTP). Health check path: `/`.
- The container runs as the non-root user `appuser`.
- A `/app/VERSION` file contains the UTC build timestamp.
  View it with `docker run --rm horse-api cat /app/VERSION`.
- Uvicorn binds to `0.0.0.0` so the service is reachable from outside the container.
- Service name: `api-zwvq5`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) to inject them.
