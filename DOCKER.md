# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`, `main.py`, and `requirements.txt`).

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

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- Application: FastAPI served by Uvicorn, bound to `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- `/app/VERSION` holds the UTC timestamp recorded when the image was built.
  Check it with `docker run --rm horse-api cat /app/VERSION`.
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

The application reads no environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) to inject them.
