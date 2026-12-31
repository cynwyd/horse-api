# horse-api Docker Instructions

FastAPI service (service name: `api-s7bcj`) served with uvicorn on port 8000.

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

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- Runs as non-root user `appuser`.
- The server binds to `0.0.0.0:8000`. The repository has no `index.js`, so the container-compatible binding is set in the uvicorn start command.
- `/app/VERSION` contains the UTC build timestamp, generated at image build time. Check it with `docker run --rm horse-api cat /app/VERSION`.
- Health check endpoint: `GET /` returns HTTP 200.

## Environment variables

None required.

## Secrets

The application has no secrets. If you add any later, inject them at runtime with [ECS secrets from AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS with Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Don't hardcode them in the image.
