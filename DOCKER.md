# horse-api Docker Instructions

FastAPI service (Uvicorn) exposing `GET /` on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3)
- Port: 8000 (HTTP). Health check path: `/` (expects HTTP 200)
- The container runs as the non-root user `appuser`.
- A `VERSION` file with the image build timestamp (UTC) is written to `/app/VERSION`.
- Uvicorn binds to `0.0.0.0`.

## Environment variables

None required.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
