# horse-api (horse-api-c74fi) Docker Instructions

FastAPI application served by uvicorn on port 8000. The image is based on Amazon Linux 2023, runs as a non-root user (`appuser`), and contains a `/app/VERSION` file with the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-c74fi .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-c74fi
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
docker run --rm horse-api-c74fi cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Ports

| Port | Protocol | Description |
|------|----------|-------------|
| 8000 | HTTP     | FastAPI / uvicorn. Health check: `GET /` |

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not bake secrets into the image.
