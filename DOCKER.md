# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-swnfe .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-swnfe
```

Test the application:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- Runs as the non-root user `appuser`.
- Listens on port `8000` and binds to `0.0.0.0`.
- Health check endpoint: `GET /` (HTTP 200).
- `/app/VERSION` holds the UTC build timestamp.
- Service name: `api-swnfe`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application does not use any secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them or baking them into the image.

## Notes

- The repository has no `index.js`, so the requested hostname change from `127.0.0.1` to `0.0.0.0` did not apply. Uvicorn binds to `0.0.0.0` in the `CMD`.
