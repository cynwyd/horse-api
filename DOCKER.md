# Docker Instructions for horse-api-3eowi

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the application location is `.`).

```
# From the root of the extracted source archive:
docker build -t horse-api-3eowi .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-3eowi
```

Then test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Notes

- The server listens on `0.0.0.0:8000`.
- A `VERSION` file containing the UTC build timestamp is written to `/app/VERSION` at image build time.
  ```
  docker run --rm horse-api-3eowi cat /app/VERSION
  ```
- The container runs as the non-root user `appuser`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.
