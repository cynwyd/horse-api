# Docker Instructions

## Build

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

The build writes a `VERSION` file (UTC build timestamp) to `/app/VERSION` in the image.

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the service:

```
curl http://localhost:8000/
```

Check the version:

```
docker run --rm horse-api cat /app/VERSION
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3
- Port: 8000 (HTTP). The health check path is `/`.
- The app runs as the non-root user `appuser` and binds to `0.0.0.0`.
- Required environment variables: none.

## Secrets

The application does not use secrets. If you add any, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
rather than baking them into the image.
