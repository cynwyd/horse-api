# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The container runs as the non-root user `appuser`.
- Listening port: `8000`. Uvicorn binds to `0.0.0.0`.
- Health check path: `/` (expects HTTP 200).
- A `VERSION` file containing the UTC build timestamp is written to `/app/VERSION`.
  Check it with `docker run --rm horse-api cat /app/VERSION`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application has no secrets. For future secrets, use
[Amazon ECS with AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS security best practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
(Secrets Manager or KMS encryption). Do not hardcode them in the image.
