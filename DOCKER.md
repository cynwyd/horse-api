# Docker Instructions for horse-api-z17au

FastAPI application served by uvicorn on port 8000. The image includes a `/app/VERSION` file containing the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-z17au .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-z17au
```

Test the service:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

Check the build version:

```
docker run --rm horse-api-z17au cat /app/VERSION
```

## Environment variables

The application does not read any environment variables.

## Notes

- The server binds to `0.0.0.0:8000` and runs as the non-root user `appuser`.
- Health check endpoint: `GET /` (expects HTTP 200).
- No secrets are required. If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.
