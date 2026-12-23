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

Test the application:

```
curl http://localhost:8000/
```

The expected response is `{"status":"healthy","message":"Hello from inside the container!"}`.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- Port: `8000` (HTTP). The health check path is `/`.
- Process: `uvicorn main:app --host 0.0.0.0 --port 8000`. It runs as the non-root user `appuser`.
- Service name: `api-9hkn1`.
- Build timestamp: the build writes it in UTC to `/app/VERSION`. To read it, run `docker run --rm horse-api cat /app/VERSION`.

## Environment variables

The application needs no environment variables.

## Secrets

The application has no secrets. If you add any later, inject them at runtime. On ECS you can use [AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html). On EKS you can use [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake secrets into the image.
