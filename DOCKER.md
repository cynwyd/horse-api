# Docker Instructions

## Build

The build context must be the root of the extracted source directory, which is the directory that contains the `Dockerfile`.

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

The expected response is `{"status":"healthy","message":"Hello from inside the container!"}`.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`, with Python 3 and FastAPI served by uvicorn.
- Port: `8000` (HTTP). The health check path is `/`.
- The container runs as the non-root user `appuser`.
- The image contains a `/app/VERSION` file with the UTC build timestamp.
- Suggested service name: `api-n7vj6`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If you add any, store them in AWS Secrets Manager. Inject them with [ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Don't bake them into the image.
