# Docker Instructions for horse-api-ue5ow

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-ue5ow .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-ue5ow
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3
- Port: `8000` (HTTP, health check path `/`)
- The process runs as the non-root user `appuser`.
- `/app/VERSION` contains the UTC timestamp of the image build.
- The service name is `horse-api-ue5ow`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
