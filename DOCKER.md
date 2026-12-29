# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000. The image includes a `VERSION` file at `/app/VERSION` containing the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory.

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

Check the build timestamp:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

None required.

## Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI API. Health check: `GET /` |

## Notes

- The application runs as the non-root user `appuser` and binds to `0.0.0.0`.
- The application has no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
