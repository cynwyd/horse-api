# Docker Instructions for horse-api-wddtu

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api-wddtu .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-wddtu
```

Then test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3, FastAPI, Uvicorn).
- Port: `8000` (HTTP). Health check path: `/` (expects HTTP 200).
- The server binds to `0.0.0.0` and runs as the non-root user `appuser`.
- A `VERSION` file containing the UTC build timestamp is at `/app/VERSION`:
  `docker run --rm horse-api-wddtu cat /app/VERSION`
- Service name: `horse-api-wddtu`.

## Environment variables

The application does not read any environment variables, so none are required.

## Secrets

The application has no secrets. If you add any, store them in AWS Secrets Manager and inject them as environment variables:
- ECS: https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html
- EKS: https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html
