# horse-api-4pc9r – Docker Instructions

FastAPI application served by Uvicorn on Amazon Linux 2023 (Python 3).

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api-4pc9r .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-4pc9r
```

Then open `http://localhost:8000/`. The health check path is `/` and it returns HTTP 200.

## Details

- The container listens on port 8000 and binds to `0.0.0.0`.
- The container runs as the non-root user `appuser`.
- A `VERSION` file at `/app/VERSION` holds the UTC build timestamp.
  To read it, run `docker run --rm horse-api-4pc9r cat /app/VERSION`.
- The application does not read any environment variables.
- The application does not need any secrets. If you add secrets later, inject them with AWS Secrets Manager through
  [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
  [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
- The service name used for deployment is `api-4pc9r`.
