# Docker Instructions for horse-api-ox3wm

FastAPI application served with Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (application location `.`).

```
# From the root of the extracted source archive:
docker build -t horse-api-ox3wm .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-ox3wm
```

Test the service:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The container runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- A `/app/VERSION` file containing the UTC build timestamp is created at image build time.
- Health check endpoint: `GET /` (returns HTTP 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use any secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding values.
