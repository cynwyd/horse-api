# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000. The image includes a `/app/VERSION` file containing the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-3c5bv .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-3c5bv
```

Test the service:

```
curl http://localhost:8000/
```

Check the build timestamp:

```
docker run --rm horse-api-3c5bv cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If any are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Ports

- 8000 (HTTP). The health check path is `/`.
