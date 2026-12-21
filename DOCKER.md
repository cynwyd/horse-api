# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000. The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build

The build context must be the root of the extracted source directory (application location `.`).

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

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

Check the build timestamp:

```
docker run --rm horse-api cat /app/VERSION
```

## Configuration

- Port: 8000 (HTTP). Uvicorn binds to `0.0.0.0`.
- Health check path: `/` (expects HTTP 200).
- Environment variables: none required.
- Secrets: none used. If secrets are added later, use AWS Secrets Manager with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
