# Docker Instructions for horse-api-c1pqe

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py`, and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-c1pqe .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-c1pqe
```

Test the endpoint:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION file

A `VERSION` file containing the UTC build timestamp is written to `/app/VERSION` at build time:

```
docker run --rm horse-api-c1pqe cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Notes

- The container runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- Health check path: `/` (HTTP 200).
