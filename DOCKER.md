# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

The API is then available at http://localhost:8000/ (health endpoint: `GET /`, returns HTTP 200).

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- The app runs as the non-root user `appuser` with uvicorn bound to `0.0.0.0:8000`.
- A `VERSION` file containing the UTC build timestamp is written to `/app/VERSION`.
  To read it: `docker run --rm horse-api cat /app/VERSION`
- The application reads no environment variables and needs no external services or volumes.
- If secrets are added later, use AWS Secrets Manager with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
