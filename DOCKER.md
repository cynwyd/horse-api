# horse-api Docker Instructions

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`).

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

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The application runs as the non-root user `appuser`.
- Uvicorn listens on `0.0.0.0:8000`.
- A `/app/VERSION` file containing the UTC build timestamp is generated at image build time.
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
