# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3
- The application runs as the non-root user `appuser`
- Port: `8000` (HTTP). Uvicorn binds to `0.0.0.0`
- Health check path: `/` (expects HTTP 200)
- A `VERSION` file containing the UTC build timestamp is included at `/app/VERSION`:
  `docker run --rm horse-api cat /app/VERSION`
- Suggested service name: `api-yeh6x`

## Environment variables

None are required.

## Secrets

The application does not use secrets. If you add any later, store them in AWS Secrets Manager and inject them with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
