# Docker Instructions for horse-api-gwd52

FastAPI application served with Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-gwd52 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-gwd52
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
- A `/app/VERSION` file containing the UTC build timestamp is created at image build time.
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of baking them into the image.

## Notes

- The repository contains no `index.js`, so no hostname change was needed there. Uvicorn is started with `--host 0.0.0.0`.
