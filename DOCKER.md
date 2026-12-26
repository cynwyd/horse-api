# Docker Instructions for horse-api

## Build

The build context must be the root of the extracted source directory (the directory that contains `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-hi1lw .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-hi1lw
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
- Framework: FastAPI served by Uvicorn, bound to `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- `/app/VERSION` holds the UTC timestamp of the image build. Read it with:
  `docker run --rm horse-api-hi1lw cat /app/VERSION`
- Service name: `horse-api-hi1lw`.
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

None are required.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with Amazon ECS
(https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or Amazon EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
