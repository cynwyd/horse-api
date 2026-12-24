# Docker Instructions

Service name: `api-og64j`

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t api-og64j .
```

## Run

```
docker run --rm -p 8000:8000 api-og64j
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
- The app is a FastAPI application served by uvicorn, bound to `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- A `/app/VERSION` file containing the UTC build timestamp is created at build time. View it with:
  `docker run --rm api-og64j cat /app/VERSION`
- Health check path: `/` (expects HTTP 200).

## Environment variables

None required.

## Secrets

The application does not use secrets. If you add any, store them in AWS Secrets Manager. Inject them into the container through
[ECS secrets](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Do not hardcode them in the image.
