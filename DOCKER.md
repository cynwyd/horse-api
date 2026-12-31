# Docker Instructions

This is a FastAPI application served by Uvicorn on port 8000. The service name is `api-zfqcu`.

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

Then test it:

```
curl http://localhost:8000/
```

The response is `{"status":"healthy","message":"Hello from inside the container!"}`.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`.
- The app runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- The image contains `/app/VERSION`, which holds the UTC timestamp of the image build.
- Health check path: `/` (expected status 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager. With ECS, inject them as [container secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html). With EKS, follow the [EKS security guidance](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake secrets into the image.
