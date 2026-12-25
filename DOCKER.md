# Docker Instructions

## Build

The build context must be the root of the extracted source directory (application location `.`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

The API listens on `0.0.0.0:8000`. Verify with:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and FastAPI/Uvicorn from `requirements.txt`.
- The container runs as the non-root user `appuser`.
- A `VERSION` file with the build timestamp (UTC) is created at `/app/VERSION`.
- Service name: `api-8t2v7`.

## Environment variables

None required.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than hardcoding values.
