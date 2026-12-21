# Docker Instructions for horse-api-qc0k0

FastAPI application served by uvicorn on port 8000. The container runs as a non-root user (`appuser`).

## Build

The build context is the root of the extracted source directory (the application location is `.`).

```
# From the root of the extracted source archive:
docker build -t horse-api-qc0k0 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-qc0k0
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

- **Base image:** `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- **Port:** 8000 (HTTP). The health check path is `/`.
- **Bind address:** uvicorn binds to `0.0.0.0` so the service is reachable from outside the container. The repository has no `index.js`, so the host is set in the container `CMD`.
- **VERSION file:** `/app/VERSION` contains the UTC build timestamp, written at image build time.
- **Service name:** `horse-api-qc0k0`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application has no secrets. If you add any, use AWS Secrets Manager. With Amazon ECS, see https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html. With Amazon EKS, see https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html.
