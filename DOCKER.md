# Docker Instructions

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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- Runtime: Python 3 with FastAPI and Uvicorn, running as non-root user `appuser`
- Port: `8000` (HTTP). Uvicorn binds to `0.0.0.0` for container compatibility.
- Health check path: `/` (expects HTTP 200)
- A `VERSION` file containing the UTC build timestamp is written to `/app/VERSION` at image build time.

## Environment Variables

The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of hardcoding them or placing them in the image.
