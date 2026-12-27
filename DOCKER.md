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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The application is a FastAPI app served by Uvicorn on `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- A `/app/VERSION` file containing the UTC build timestamp is included in the image.
  Check it with: `docker run --rm horse-api cat /app/VERSION`
- Health check endpoint: `GET /` (HTTP 200).
- Service name: `api-hmmxp`.

## Environment variables

None required.

## Secrets

The application uses no secrets. For future secret values, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than hardcoding them.
