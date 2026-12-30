# Docker Instructions

## Build

The build context must be the root of the extracted source directory (where `Dockerfile` is located).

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

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3
- The app runs as the non-root user `appuser`.
- The service listens on `0.0.0.0:8000` (uvicorn).
- A `VERSION` file with the UTC build timestamp is included at `/app/VERSION`.
  Check it with: `docker run --rm horse-api cat /app/VERSION`
- Service name: `api-ea8p1`
- Health check endpoint: `GET /` (expects HTTP 200)

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.
