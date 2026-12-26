# Docker Instructions for horse-api-sqtn0

FastAPI application served by Uvicorn on port 8000, running as a non-root user (`appuser`).

## Build

The build context must be the root of the extracted source directory (the directory containing the `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api-sqtn0 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-sqtn0
```

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Notes

- Uvicorn binds to `0.0.0.0:8000`.
- A `/app/VERSION` file containing the UTC build timestamp is generated at image build time.
  To read it: `docker run --rm horse-api-sqtn0 cat /app/VERSION`
- The service name is `horse-api-sqtn0`.
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Persistent storage

None required. The application is stateless.
