# horse-api-g2c4b Docker Instructions

FastAPI application served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing the `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api-g2c4b .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-g2c4b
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- Runs as non-root user `appuser`
- Listens on `0.0.0.0:8000`
- Health check path: `/` (HTTP 200)
- A `/app/VERSION` file is generated at build time with the build timestamp (UTC).
  View it with `docker run --rm horse-api-g2c4b cat /app/VERSION`.

## Environment variables

None required.

## Secrets

The application does not use any secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.
