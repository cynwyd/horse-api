# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000.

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

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Notes

- The container listens on `0.0.0.0:8000` and runs as the non-root user `appuser`.
- A `VERSION` file containing the UTC build timestamp is located at `/app/VERSION` in the image.
  ```
  docker run --rm horse-api cat /app/VERSION
  ```
- The application requires no environment variables, databases or external services.
- If secrets are added in the future, use AWS Secrets Manager with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
