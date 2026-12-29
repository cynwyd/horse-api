# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t api-7w3yn .
```

## Run

```
docker run --rm -p 8000:8000 api-7w3yn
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and FastAPI served by Uvicorn.
- The container listens on port `8000`, bound to `0.0.0.0`.
- The process runs as the non-root user `appuser`.
- The image contains `/app/VERSION`, which holds the UTC build timestamp. To view it, run `docker run --rm api-7w3yn cat /app/VERSION`.
- Health check path for orchestrators: `GET /` (expects HTTP 200).

## Environment variables

None are required.

## Secrets

The application uses no secrets. If you add any later, inject them at runtime with AWS Secrets Manager through [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Don't bake them into the image.
