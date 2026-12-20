# Running horse-api in Docker

FastAPI application served by uvicorn on port 8000.

## Build

The build context is the root of the source directory (where `Dockerfile` is located).

```
# From the root of the extracted source archive:
docker build -t horse-api-g2amo .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-g2amo
```

Then test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The container runs as the non-root user `appuser`.
- The server binds to `0.0.0.0:8000`.
- A `/app/VERSION` file holds the UTC timestamp of the image build:
  `docker run --rm horse-api-g2amo cat /app/VERSION`
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

The application does not read any environment variables.

## Secrets

The application needs no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
rather than baking them into the image.
