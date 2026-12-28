# Docker Instructions for horse-api-v7izr

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-v7izr .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-v7izr
```

Test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The app runs as the non-root user `appuser`.
- Port: `8000` (HTTP). Health check path: `/`.
- Uvicorn binds to `0.0.0.0` so the service is reachable from outside the container.
- A `VERSION` file with the UTC build timestamp is at `/app/VERSION`.

  ```
  docker run --rm horse-api-v7izr cat /app/VERSION
  ```

## Environment variables

None required.

## Secrets

The application needs no secrets. If you add any later, use AWS Secrets Manager
with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
Don't hardcode them in the image.
