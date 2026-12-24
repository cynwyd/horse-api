# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-wtbmr .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-wtbmr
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and FastAPI served by uvicorn.
- Port: `8000` (HTTP). Health check path: `/`.
- uvicorn binds to `0.0.0.0` so the service is reachable from outside the container.
- The container runs as the non-root user `appuser`.
- A `VERSION` file with the UTC build timestamp is included at `/app/VERSION`.
  Check it with: `docker run --rm horse-api-wtbmr cat /app/VERSION`
- Service name used in deployment metadata: `api-wtbmr`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of baking them into the image.
