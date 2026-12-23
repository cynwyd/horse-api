# Docker Instructions

## Application
FastAPI application served by uvicorn on port 8000. The service name is `api-uary6`.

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

- The image contains a `/app/VERSION` file with the UTC build timestamp. To read it, run `docker run --rm horse-api cat /app/VERSION`.
- uvicorn binds to `0.0.0.0:8000` so the app is reachable from outside the container. The repository has no `index.js`, so the bind address is set in the Dockerfile `CMD`.
- The application runs as the non-root user `appuser`.
- The application requires no environment variables, databases or persistent volumes.
- For secrets in future versions of this application, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
