# Docker Instructions for horse-api

FastAPI service (service name: `api-1ar0m`) served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py`, and `requirements.txt`).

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
- The container runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- A `/app/VERSION` file containing the UTC build timestamp is created at image build time. View it with `docker run --rm horse-api cat /app/VERSION`.
- The repository has no `index.js`, so the requested 127.0.0.1 to 0.0.0.0 hostname change is applied through the Uvicorn `--host 0.0.0.0` start argument.

## Environment variables

The application requires no environment variables.

## Secrets

The application has no secrets today. If you add some, store them in AWS Secrets Manager and inject them into the container.
- For Amazon ECS, see https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html
- For Amazon EKS, see https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html

## Health check

Use `GET /` and expect HTTP 200.
