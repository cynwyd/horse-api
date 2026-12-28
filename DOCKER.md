# Docker Instructions

FastAPI application served with uvicorn on port 8000. The image runs as a non-root user (`appuser`) and includes a `/app/VERSION` file containing the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t api-4zh0t .
```

## Run

```
docker run --rm -p 8000:8000 api-4zh0t
```

The application listens on `0.0.0.0:8000`.

## Verify

```
curl http://localhost:8000/
# {"status":"healthy","message":"Hello from inside the container!"}

docker run --rm api-4zh0t cat /app/VERSION
```

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with [Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Health check

`GET /` returns HTTP 200.
