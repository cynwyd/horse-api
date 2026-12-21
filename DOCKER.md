# Docker Instructions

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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- Server: Uvicorn, bound to `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- `/app/VERSION` contains the UTC timestamp of the image build.
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

The application does not read any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with ECS
(https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
Do not hardcode secrets in the image or source code.
