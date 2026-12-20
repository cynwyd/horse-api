# Docker Instructions for horse-api (service: api-zi2oi)

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-zi2oi .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-zi2oi
```

Test the application:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3, FastAPI, uvicorn)
- Port: `8000` (HTTP). Health check path: `/` (expects HTTP 200).
- uvicorn binds to `0.0.0.0` so the service accepts external connections.
- The container runs as a non-root user (`appuser`).
- A `/app/VERSION` file containing the build timestamp (UTC) is generated at image build time.

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.
