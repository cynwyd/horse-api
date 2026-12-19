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
- Runs as non-root user `appuser`.
- Listens on `0.0.0.0:8000`.
- `/app/VERSION` holds the UTC timestamp from image build time.
- Service name: `horse-api-cfdoi`.
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

None required.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of baking them into the image.
