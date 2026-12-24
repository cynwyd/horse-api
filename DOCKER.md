# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing the `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

The build writes a `VERSION` file containing the UTC build timestamp to `/app/VERSION` in the image.

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the application:

```
curl http://localhost:8000/
```

Check the build timestamp:

```
docker run --rm --entrypoint cat horse-api /app/VERSION
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3
- Server: Uvicorn, bound to `0.0.0.0:8000`
- Runs as the non-root user `appuser`
- Health check endpoint: `GET /` (HTTP 200)

## Environment variables

The application requires none.

## Secrets

The application has no secrets. If you add any, store them in AWS Secrets Manager. Inject them with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake them into the image.
