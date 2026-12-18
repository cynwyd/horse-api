# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-rpypn .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-rpypn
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- The application is a FastAPI service served by uvicorn. It binds to `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- `/app/VERSION` contains the UTC timestamp of the image build.
  Read it with `docker run --rm horse-api-rpypn cat /app/VERSION`.
- Service name: `horse-api-rpypn`.

## Environment variables

None are required.

## Secrets

The application doesn't use secrets. If you add any later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
Don't hardcode them in the image.

## Health check

`GET /` returns HTTP 200.
