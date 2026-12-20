# horse-api-x1uun - Docker Instructions

FastAPI application served by uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-x1uun .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-x1uun
```

Then open http://localhost:8000/ (returns a JSON health message).

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` (Python 3, pip)
- Runs as non-root user `appuser`
- Listens on `0.0.0.0:8000`
- `/app/VERSION` contains the UTC timestamp of the image build:
  `docker run --rm horse-api-x1uun cat /app/VERSION`
- Health check path: `/` (HTTP 200)

## Environment variables

None required.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.
