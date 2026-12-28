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

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3, FastAPI, Uvicorn)
- Port: `8000` (HTTP). Health check path: `/`
- The server binds to `0.0.0.0` for container compatibility.
- The container runs as the non-root user `appuser`.
- A `/app/VERSION` file containing the image build timestamp (UTC) is included in the image:
  `docker run --rm horse-api cat /app/VERSION`
- Service name: `api-i437k`

## Environment variables

The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are needed in the future, use AWS Secrets Manager with
[ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) (Secrets Manager or KMS encryption).
