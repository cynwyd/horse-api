# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-4l1a2 .
```

The build writes the current UTC build timestamp to `/app/VERSION` inside the image.

## Run

```
docker run --rm -p 8000:8000 horse-api-4l1a2
```

Test the application:

```
curl http://localhost:8000/
```

Check the version file:

```
docker run --rm --entrypoint cat horse-api-4l1a2 /app/VERSION
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- Runtime: Python 3 with FastAPI and Uvicorn
- Listens on `0.0.0.0:8000`
- Runs as the non-root user `appuser`
- Health check endpoint: `GET /` (returns HTTP 200)

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager through [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
