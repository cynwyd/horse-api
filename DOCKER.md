# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000. The image is based on Amazon Linux 2023 and runs as a non-root user (`appuser`).

## Build

The build context must be the root of the extracted source directory (the application location is `.`).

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

## Image details

- Port: 8000 (HTTP). Health check path: `/` (expects 200).
- Uvicorn binds to `0.0.0.0`.
- `/app/VERSION` contains the UTC build timestamp. To view it, run `docker run --rm horse-api cat /app/VERSION`.
- Service name: `api-dc87z`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS security best practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake secrets into the image.
