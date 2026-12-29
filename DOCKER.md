# Docker Instructions for horse-api

FastAPI application served by uvicorn on port 8000. The image is based on Amazon Linux 2023 and runs as a non-root user (`appuser`).

## Build

The build context must be the root of the extracted source directory (application location `.`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Exposed port: 8000 (HTTP). Health check path: `/` (expects 200).
- The server binds to `0.0.0.0` so it is reachable from outside the container.
- A `VERSION` file containing the UTC build timestamp is at `/app/VERSION`:
  `docker run --rm horse-api cat /app/VERSION`
- Service name: `api-jwd4i`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
