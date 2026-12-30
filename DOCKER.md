# Docker Instructions

## Build

The build context must be the root of the source directory (the directory containing `Dockerfile`, `main.py` and `requirements.txt`).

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

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and uvicorn.
- The server listens on `0.0.0.0:8000` and runs as the non-root user `appuser`.
- Health check path: `/` (expected HTTP 200).
- A `VERSION` file is generated at image build time. It holds the UTC build timestamp and sits at `/app/VERSION`. To read it, run `docker run --rm horse-api cat /app/VERSION`.

## Environment variables

The application reads no environment variables.

## Secrets

The application uses no secrets. If you add any, store them in AWS Secrets Manager and inject them as environment variables. For ECS, see https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html. For EKS, see https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html.

## Persistent storage

None required. The application is stateless.
