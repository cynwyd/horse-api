# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000. The image is based on Amazon Linux 2023 and runs as a non-root user (`appuser`). A `VERSION` file with the UTC build timestamp is included at `/app/VERSION`.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-55gm3 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-55gm3
```

Test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

Check the build timestamp:

```
docker run --rm horse-api-55gm3 cat /app/VERSION
```

## Ports

| Port | Protocol | Description | Health check |
|------|----------|-------------|--------------|
| 8000 | HTTP | FastAPI API | `GET /` (200) |

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
