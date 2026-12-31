# Docker Instructions

Service name: `api-fq9ux`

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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- The application runs as the non-root user `appuser`.
- uvicorn listens on `0.0.0.0:8000`.
- A `/app/VERSION` file is generated at build time. It holds the UTC build timestamp.
- Health check endpoint: `GET /`, which returns HTTP 200.

## Environment variables

The application reads no environment variables, so none are required.

## Secrets

The application has no secrets. If secrets are added later, don't bake them into the image. Use [Amazon ECS secrets with AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) with Secrets Manager or KMS encryption.

## Notes

- The repository has no `index.js`, so the requested hostname change from `127.0.0.1` to `0.0.0.0` was applied to the uvicorn start command (`--host 0.0.0.0`).
