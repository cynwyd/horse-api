# Docker Instructions

## Overview
FastAPI application (`main.py`) served by Uvicorn on port 8000. The image is based on Amazon Linux 2023 and runs as a non-root user (`appuser`).

A `VERSION` file containing the UTC build timestamp is included at `/app/VERSION`.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-zxc5x .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-zxc5x
```

Test:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

Check the build version:

```
docker run --rm --entrypoint cat horse-api-zxc5x /app/VERSION
```

## Ports
| Port | Description |
|------|-------------|
| 8000 | FastAPI HTTP API (health check: `GET /`) |

## Environment variables
The application requires no environment variables.

## Secrets
The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Notes
- The server binds to `0.0.0.0` through the Uvicorn `--host` flag in the Dockerfile `CMD`. The repository has no `index.js`, so no source edit was needed.
- The service name is `horse-api-zxc5x`.
