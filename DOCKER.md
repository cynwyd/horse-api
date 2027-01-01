# horse-api-siliz – Docker instructions

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-siliz .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-siliz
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- The process runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- Health check endpoint: `GET /` (HTTP 200).
- A `VERSION` file containing the image build timestamp (UTC) is written to `/app/VERSION` in the image. A `VERSION` file is also included in the repository root.
- Service name: `horse-api-siliz`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application requires no secrets. If secrets are added later, use AWS Secrets Manager with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding values.

## Persistent storage

None required.
