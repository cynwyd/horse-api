# Docker Instructions

## Overview
FastAPI application served by Uvicorn on port 8000. The image includes a `/app/VERSION` file containing the UTC build timestamp. The service is registered as `api-tlvlj`.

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

Test:

```
curl http://localhost:8000/
```

Check the build timestamp:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables
None required.

## Health check
`GET /` returns HTTP 200.

## Secrets
No secrets are used. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
