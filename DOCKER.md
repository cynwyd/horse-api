# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-ykc65 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-ykc65
```

Then verify:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- Server: Uvicorn bound to `0.0.0.0:8000`.
- Runs as the non-root user `appuser`.
- `/app/VERSION` contains the UTC build timestamp. Read it with `docker run --rm horse-api-ykc65 cat /app/VERSION`.
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
