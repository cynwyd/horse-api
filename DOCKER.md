# horse-api (service: api-uzuz6)

FastAPI application served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-uzuz6 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-uzuz6
```

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Image details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- Runs as non-root user `appuser`
- Listens on `0.0.0.0:8000`
- `/app/VERSION` contains the UTC build timestamp:
  `docker run --rm horse-api-uzuz6 cat /app/VERSION`

## Environment variables

The application doesn't require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use [AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.

## Health check

`GET /` returns HTTP 200.
