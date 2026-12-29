# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

The API is then available at http://localhost:8000/ and returns a JSON health message.

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and pip.
- Server: `uvicorn main:app` bound to `0.0.0.0:8000`.
- The container runs as the non-root user `appuser`.
- A `/app/VERSION` file containing the UTC build timestamp is created at image build time.
- Service name: `api-zw0cb`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application has no secrets. For future secrets, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
