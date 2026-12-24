# Docker Instructions for horse-api

FastAPI application served by uvicorn on Amazon Linux 2023 (Python 3).

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-apgpq .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-apgpq
```

Test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Port: `8000` (HTTP). Health check path: `/` (expects HTTP 200).
- The server binds to `0.0.0.0` so it is reachable from outside the container.
- The image contains a `/app/VERSION` file with the UTC build timestamp:
  `docker run --rm horse-api-apgpq cat /app/VERSION`
- The container runs as the non-root user `appuser`.
- Service name: `api-apgpq`.

## Environment variables

None required.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
