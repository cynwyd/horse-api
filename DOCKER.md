# Docker Instructions for horse-api-9cp95

FastAPI application served by Uvicorn on port 8000, running as a non-root `appuser`.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-9cp95 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-9cp95
```

Test:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Configuration

| Variable | Required | Description |
|----------|----------|-------------|
| `PORT`   | No       | Port Uvicorn listens on inside the container. Defaults to `8000`. |

The application binds to `0.0.0.0` so it is reachable from outside the container.

No secrets or external services (databases, queues, etc.) are required. If secrets are added later, use AWS Secrets Manager with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of plain environment variables.

## Version

The image contains `/app/VERSION`, which holds the UTC build timestamp.

## Health check

`GET /` returns HTTP 200.
