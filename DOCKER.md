# Docker Instructions for horse-api-q7vta

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-q7vta .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-q7vta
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

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The application runs as the non-root user `appuser`.
- Uvicorn listens on `0.0.0.0:8000`.
- A `VERSION` file containing the UTC build timestamp is stored at `/app/VERSION` in the image.
  Check it with `docker run --rm horse-api-q7vta cat /app/VERSION`.
- Health check endpoint: `GET /`, which returns HTTP 200.

## Environment variables

None required.

## Secrets

The application needs no secrets. If you add any, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
Do not hardcode them in the image.
