# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-gl92k .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-gl92k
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3
- Port: `8000` (HTTP). Health check path: `/` (expects HTTP 200)
- The process runs as the non-root user `appuser`
- Uvicorn binds to `0.0.0.0`, so the service is reachable from outside the container
- `/app/VERSION` contains the UTC timestamp of the image build:
  ```
  docker run --rm horse-api-gl92k cat /app/VERSION
  ```
- Service name: `horse-api-gl92k`

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application uses no secrets. If you add secret values later, store them in AWS Secrets Manager and inject them with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
