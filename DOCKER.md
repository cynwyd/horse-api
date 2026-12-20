# Docker Instructions for horse-api-uxq5c

FastAPI application served by Uvicorn on port 8000. The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build

Run from the root of the extracted source directory:

```
docker build -t horse-api-uxq5c .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-uxq5c
```

Test with:

```
curl http://localhost:8000/
```

The expected response is `{"status":"healthy","message":"Hello from inside the container!"}`.

Read the build version with:

```
docker run --rm horse-api-uxq5c cat /app/VERSION
```

## Environment variables

The application requires no environment variables.

## Notes

- The container runs as the non-root user `appuser`.
- It listens on `0.0.0.0:8000`.
- If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
