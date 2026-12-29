# Docker Instructions

## Build

Run this from the root of the extracted source directory. The build context must be this root directory.

```
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the endpoint:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The service name is `api-gtbcv`.
- The app is FastAPI served by uvicorn, listening on `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- `/app/VERSION` holds the UTC build timestamp. To read it: `docker run --rm horse-api cat /app/VERSION`
- The health check endpoint is `GET /`. It should return HTTP 200.

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with Amazon ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or Amazon EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not hardcode secrets in the image.
