# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000. The image runs as a non-root user (`appuser`) and contains a `/app/VERSION` file with the UTC timestamp of the image build.

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`, `main.py` and `requirements.txt`).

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

## Check the build timestamp

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use any secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them in the image or source code.

## Health check

- Path: `/`
- Expected HTTP status: 200
