# horse-api Docker Instructions

FastAPI application served with uvicorn on port 8000. The image is based on Amazon Linux 2023 and runs as a non-root user (`appuser`).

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

## VERSION file

The image contains a `VERSION` file at `/app/VERSION`. It holds the UTC build timestamp in ISO 8601 format (for example `2026-12-24T12:04:47Z`). The timestamp is written when the image is built.

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP | FastAPI API. Health check: `GET /` |

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Don't bake them into the image.
