# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-f43eh .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-f43eh
```

Then open `http://localhost:8000/`. The endpoint returns a JSON health message.

## Notes

- The application listens on `0.0.0.0:8000` inside the container.
- The image contains `/app/VERSION`, which holds the UTC build timestamp.
  Check it with `docker run --rm horse-api-f43eh cat /app/VERSION`.
- The container runs as the non-root user `appuser`.
- The application requires no environment variables.
- It has no secrets. If secrets are added later, use AWS Secrets Manager with
  [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
  or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
- The repository has no `index.js`. Binding to `0.0.0.0` is set in the Uvicorn
  start command (`--host 0.0.0.0`).
