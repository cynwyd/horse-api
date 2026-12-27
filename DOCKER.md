# Docker Instructions for horse-api-ud2y3

FastAPI application served by uvicorn on port 8000, running on Amazon Linux 2023 as a non-root user (`appuser`).

## Build

```
# From the root of the extracted source archive:
docker build -t horse-api-ud2y3 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-ud2y3
```

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Port: 8000 (HTTP). Health check path: `/` (expects 200).
- The server binds to `0.0.0.0` so it is reachable from outside the container.
- A `VERSION` file with the UTC build timestamp is included at `/app/VERSION`.
  ```
  docker run --rm horse-api-ud2y3 cat /app/VERSION
  ```
- Service name: `horse-api-ud2y3`.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of baking them into the image.
