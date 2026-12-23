# Running horse-api with Docker

FastAPI application served by Uvicorn on Amazon Linux 2023 (Python 3).

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t api-ugakc .
```

The image includes a `/app/VERSION` file with the UTC build timestamp.

## Run

```
docker run --rm -p 8000:8000 api-ugakc
```

Test:

```
curl http://localhost:8000/
cat /app/VERSION   # inside the container: docker exec <container> cat /app/VERSION
```

## Configuration

| Variable | Required | Description |
|----------|----------|-------------|
| `PORT`   | No       | Port Uvicorn listens on. Defaults to `8000`. |

The application binds to `0.0.0.0` so it is reachable from outside the container. It has no other required environment variables, database, or external dependencies.

## Health check

`GET /` returns HTTP 200 with `{"status": "healthy", ...}`.

## Secrets

The application does not currently use secrets. If you add any, inject them at runtime using AWS Secrets Manager with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake them into the image.
