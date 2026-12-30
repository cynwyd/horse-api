# horse-api (service name: api-9dhiq) - Docker Instructions

FastAPI application served by uvicorn on port 8000.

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

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3, pip)
- Port: `8000` (HTTP). Uvicorn binds to `0.0.0.0`.
- Health check path: `/` (expected HTTP 200)
- Runs as non-root user `appuser`.
- A `/app/VERSION` file containing the build timestamp (UTC) is generated at image build time.
- Service name: `api-9dhiq`

## Environment variables

None required.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.

## Notes

- The repository has no `index.js`, so the requested hostname update from `127.0.0.1` to `0.0.0.0` was applied through the uvicorn `--host 0.0.0.0` start argument.
