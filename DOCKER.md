# Docker Instructions for api-fbwgd

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t api-fbwgd .
```

## Run

```
docker run --rm -p 8000:8000 api-fbwgd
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
- The application listens on `0.0.0.0:8000` and runs as the non-root `appuser`.
- A `/app/VERSION` file is generated at image build time. It contains the build timestamp in UTC.
- The service name is `api-fbwgd`.
- The repository has no `index.js`. The equivalent binding change to `0.0.0.0` is set in the Uvicorn start command in the Dockerfile.

## Environment variables

The application doesn't require any environment variables.

## Secrets

The application has no secrets. If you add secrets later, inject them at runtime. On ECS, use AWS Secrets Manager (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html). On EKS, use Secrets Manager or KMS encryption (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
