# Docker Instructions

## Build

The build context must be the root of the source directory (where `Dockerfile` is located).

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

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`, running Python 3 with FastAPI and uvicorn.
- The application listens on port `8000` and binds to `0.0.0.0`.
- The image contains a `/app/VERSION` file with the UTC build timestamp.
  To read it: `docker run --rm horse-api cat /app/VERSION`
- The container runs as the non-root user `appuser`.
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

The application reads no environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of
hardcoding them.
