# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-kmkvq .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-kmkvq
```

The API listens on `0.0.0.0:8000`. Test it with:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and Uvicorn/FastAPI.
- The container runs as the non-root user `appuser`.
- A `VERSION` file with the UTC build timestamp is included at `/app/VERSION`.
  Check it with `docker run --rm horse-api-kmkvq cat /app/VERSION`.
- Health check endpoint: `GET /` (returns HTTP 200).

## Environment variables

None required.

## Secrets

The application needs no secrets. If you add any later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
to inject them as environment variables.
