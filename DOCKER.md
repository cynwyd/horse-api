# Docker Instructions for horse-api

FastAPI service served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-1xkqt .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-1xkqt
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
- The application listens on `0.0.0.0:8000`.
- A `/app/VERSION` file containing the UTC build timestamp is included in the image. View it with `docker run --rm horse-api-1xkqt cat /app/VERSION`.
- Service name: `horse-api-1xkqt`.

## Environment variables

None required.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
