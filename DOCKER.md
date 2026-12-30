# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the application location is `.`).

```
# From the root of the extracted source archive:
docker build -t horse-api-92n72 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-92n72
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- The app is a FastAPI application served by Uvicorn on `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- A `VERSION` file with the UTC build timestamp is written to `/app/VERSION`.
  Read it with `docker run --rm horse-api-92n72 cat /app/VERSION`.
- The service name is `api-92n72`. It includes the requested `-92n72` suffix.
- The repository has no `index.js`. Uvicorn binds to `0.0.0.0` in the Dockerfile `CMD`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application needs no secrets. If you add some, store them in AWS Secrets Manager. Inject them into the container with
[ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).

## Health check

`GET /` returns HTTP 200.
