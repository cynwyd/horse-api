# horse-api-hxrhf — Docker instructions

FastAPI application served by Uvicorn on port 8000, on an Amazon Linux 2023 base image. The container runs as a non-root user (`appuser`). A `/app/VERSION` file containing the UTC build timestamp is included in the image.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-hxrhf .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-hxrhf
```

Test the service:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

Check the build version:

```
docker run --rm horse-api-hxrhf cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Health check

`GET /` returns HTTP 200.
