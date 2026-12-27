# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`).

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

The health check path is `/` and returns HTTP 200.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- Application: FastAPI served by Uvicorn on `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- A `VERSION` file with the UTC build timestamp is included at `/app/VERSION`.
  Check it with `docker run --rm horse-api cat /app/VERSION`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) secret handling.
Do not bake secrets into the image.
