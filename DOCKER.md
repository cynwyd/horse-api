# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t cynwyd-horse-api-api-1qfyr .
```

## Run

```
docker run --rm -p 8000:8000 cynwyd-horse-api-api-1qfyr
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3, FastAPI, Uvicorn)
- Port: `8000` (HTTP). Health check path: `/`
- The app listens on `0.0.0.0` and runs as the non-root user `appuser`.
- A `/app/VERSION` file containing the UTC build timestamp is created at image build time.
  View it with `docker run --rm cynwyd-horse-api-api-1qfyr cat /app/VERSION`.
- Service name: `cynwyd-horse-api-api-1qfyr`

## Environment variables

The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of baking them into the image.
