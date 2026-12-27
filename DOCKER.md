# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t api-khrvn .
```

## Run

```
docker run --rm -p 8000:8000 api-khrvn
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip
- Server: Uvicorn, bound to `0.0.0.0:8000`
- Runs as non-root user `appuser`
- A `VERSION` file with the UTC build timestamp is included at `/app/VERSION`:
  ```
  docker run --rm api-khrvn cat /app/VERSION
  ```
- Health check endpoint: `GET /` (HTTP 200)

## Environment variables

The application does not require any environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.
