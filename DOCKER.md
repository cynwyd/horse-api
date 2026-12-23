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
- The app runs as the non-root user `appuser`.
- The service listens on `0.0.0.0:8000`, which is the container-compatible binding.
- A `VERSION` file at `/app/VERSION` holds the UTC build timestamp:
  `docker run --rm horse-api cat /app/VERSION`
- Service name: `api-1zvr2`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. For future secrets, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
