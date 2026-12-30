# horse-api-gbx6t - Docker instructions

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-gbx6t .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-gbx6t
```

Then test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Environment variables

None required.

## Notes

- The server binds to `0.0.0.0:8000` so it is reachable from outside the container.
- The container runs as a non-root user (`appuser`).
- The application is stateless and needs no persistent volumes.
- If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.
