# Docker Instructions for horse-api-i7jry

FastAPI application served with Uvicorn on port 8000. The image includes a `VERSION` file at `/app/VERSION` containing the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory (the same directory that contains the Dockerfile).

```
# From the root of the extracted source archive:
docker build -t horse-api-i7jry .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-i7jry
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
docker run --rm horse-api-i7jry cat /app/VERSION
```

## Environment variables

The application requires no environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Health check

`GET /` on port 8000 returns HTTP 200.
