# Docker Instructions

This is a FastAPI application served by uvicorn on port 8000.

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

The expected response is `{"status":"healthy","message":"Hello from inside the container!"}`.

## VERSION file

The image contains `/app/VERSION`, which holds the UTC build timestamp.

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application doesn't require any environment variables.

## Secrets

The application doesn't use secrets. If you add any, store them in AWS Secrets Manager. Inject them into [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) tasks, or into [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) workloads, instead of baking them into the image.

## Notes

- The container runs as the non-root user `appuser`.
- The server binds to `0.0.0.0:8000`.
- The health check endpoint is `GET /`, which returns HTTP 200.
