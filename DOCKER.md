# horse-api Docker Instructions

FastAPI application served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-4f1rf .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-4f1rf
```

Test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Notes

- The server binds to `0.0.0.0:8000`. This is set in the `CMD` of the Dockerfile.
- A `VERSION` file containing the UTC build timestamp is written to `/app/VERSION` at image build time.
  ```
  docker run --rm horse-api-4f1rf cat /app/VERSION
  ```
- The repository has no `index.js`. The requested host change from `127.0.0.1` to `0.0.0.0` is applied in the uvicorn start command.
- The container runs as the non-root user `appuser`.
- The application reads no environment variables and needs no secrets. For secrets in your own extensions, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
- The health check endpoint is `GET /`, which returns HTTP 200.
