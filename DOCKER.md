# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-yarac .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-yarac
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- Runtime: Python 3 with FastAPI and Uvicorn, running as non-root `appuser`
- Port: 8000 (HTTP). Uvicorn binds to `0.0.0.0`.
- Health check: `GET /` returns HTTP 200
- A `VERSION` file with the UTC build timestamp is at `/app/VERSION`:
  `docker run --rm horse-api-yarac cat /app/VERSION`

## Environment variables

None required.

## Secrets

The application needs no secrets. If you add any, use AWS Secrets Manager
with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of hardcoding them in the image or source code.
