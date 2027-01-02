# horse-api Docker Instructions

FastAPI application served by uvicorn on port 8000. Base image: `public.ecr.aws/amazonlinux/amazonlinux:latest` (Amazon Linux 2023).

## Build

The build context must be the root of the extracted source directory (the same directory that contains `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-8z43y .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-8z43y
```

Test the service:

```
curl http://localhost:8000/
# {"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Exposed port: `8000` (HTTP). Health check path: `/` (returns 200).
- The app binds to `0.0.0.0` so it is reachable from outside the container.
- The container runs as the non-root user `appuser`.
- `/app/VERSION` contains the UTC timestamp of the image build.
- Service name: `horse-api-8z43y`.

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Persistent storage

None. The application is stateless.
