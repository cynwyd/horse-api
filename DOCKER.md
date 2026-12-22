# Docker Instructions

## Build

The build context must be the root of the extracted source directory, which is the directory containing the `Dockerfile`.

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3
- Server: uvicorn, bound to `0.0.0.0:8000`
- Runs as the non-root user `appuser`
- Health check endpoint: `GET /` (HTTP 200)
- A `/app/VERSION` file holds the UTC timestamp of the image build.
- Service name: `api-qn6hx`

## Environment variables

The application reads no environment variables.

## Secrets

The application needs no secrets. If you add any, store them in AWS Secrets Manager and inject them at runtime:
- ECS: https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html
- EKS: https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html

## Logging

Uvicorn writes logs to stdout and stderr, which ECS and EKS collect.
