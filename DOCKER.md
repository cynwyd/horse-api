# Docker Instructions

This image runs a FastAPI service (`main.py`) with uvicorn on port 8000. It uses the Amazon Linux 2023 base image and runs as a non-root user (`appuser`).

## Build

The build context must be the root of the extracted source directory (the directory that contains `Dockerfile`, `main.py` and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t api-io1q2 .
```

## Run

```
docker run --rm -p 8000:8000 api-io1q2
```

Test the service:

```
curl http://localhost:8000/
```

The endpoint returns `{"status": "healthy", "message": "Hello from inside the container!"}`. You can use `/` as the health check path and expect an HTTP 200 response.

## VERSION file

The image contains `/app/VERSION`, which holds the UTC build timestamp. To read it:

```
docker run --rm api-io1q2 cat /app/VERSION
```

## Environment variables

The application doesn't require any environment variables.

## Secrets

The application doesn't use secrets. If you add any, don't hardcode them. Use [Amazon ECS secrets with AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [Amazon EKS security practices](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) (Secrets Manager or KMS encryption).

## Notes

- The service name is `api-io1q2`.
- uvicorn binds to `0.0.0.0` so the service is reachable from outside the container. The repository has no `index.js`, so no source edit was needed.
