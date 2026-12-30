# Docker Instructions

This application is a FastAPI service served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing the `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t api-5zahv .
```

## Run

```
docker run --rm -p 8000:8000 api-5zahv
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- Runs as the non-root user `appuser`
- Listens on `0.0.0.0:8000`
- Health check endpoint: `GET /` (HTTP 200)
- A `VERSION` file containing the build timestamp (UTC) is created at `/app/VERSION` in the image.

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use any secrets. If secrets are added in the future, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of embedding them in the image.

## Notes

- The repository does not contain an `index.js` file, so no hostname change was needed. The container binds to `0.0.0.0` through the Uvicorn start command.
