# Docker instructions for horse-api

FastAPI service served by Uvicorn on port 8000. The image runs as a non-root user (`appuser`) and includes a `/app/VERSION` file containing the UTC timestamp of the image build.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the service:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Check the build version

```
docker run --rm --entrypoint cat horse-api /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Health check

HTTP `GET /` on port 8000 returns `200`.
