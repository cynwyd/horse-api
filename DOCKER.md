# Docker Instructions

## Overview
FastAPI application (service name `horse-api-7mzrp`) served by Uvicorn on port 8000.
The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build
The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-7mzrp .
```

## Run
```
docker run --rm -p 8000:8000 horse-api-7mzrp
```

Test it:
```
curl http://localhost:8000/
```

Check the build timestamp:
```
docker run --rm --entrypoint cat horse-api-7mzrp /app/VERSION
```

## Environment variables
None are required. The application reads no environment variables.

## Ports
- 8000 (HTTP). Health check path: `/`, expected status 200.

## Secrets
The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
