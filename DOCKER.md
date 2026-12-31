# horse-api-voc56 – Docker instructions

FastAPI service (Python 3, Uvicorn) listening on port 8000.

## Build

The build context must be the root of the extracted source directory (where `Dockerfile` is located).

```
# From the root of the extracted source archive:
docker build -t horse-api-voc56 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-voc56
```

Test it:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023`
- The application runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- A `VERSION` file with the UTC build timestamp is written to `/app/VERSION` during the image build:
  `docker run --rm horse-api-voc56 cat /app/VERSION`
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application has no secrets. If you add any, store them in AWS Secrets Manager and inject them as environment variables:
- ECS: https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html
- EKS: https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html
