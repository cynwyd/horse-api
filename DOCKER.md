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

The API is then available at `http://localhost:8000/`. A `GET /` request returns HTTP 200 and can be used as the health check endpoint.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3
- Server: Uvicorn, bound to `0.0.0.0:8000`
- The container runs as the non-root user `appuser`
- A `VERSION` file containing the image build timestamp (UTC) is located at `/app/VERSION`
- Logs are written to stdout and stderr

## Environment variables

None required.

## Secrets

The application requires no secrets. If secrets are added later, use AWS Secrets Manager with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.
