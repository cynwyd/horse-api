# Docker Instructions — horse-api-274g9

## Overview

A FastAPI REST API served by Uvicorn on port `8000`. The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp (UTC ISO 8601).

## Build

```bash
# From the root of the extracted source directory:
docker build -t horse-api-274g9 .
```

## Run

```bash
docker run -p 8000:8000 horse-api-274g9
```

## Verify

```bash
curl http://localhost:8000/
# Expected: {"status":"healthy","message":"Hello from inside the container!"}
```

## Check VERSION file

```bash
docker run --rm horse-api-274g9 cat /app/VERSION
# Expected: 2024-xx-xxTxx:xx:xxZ  (UTC timestamp from build time)
```

## Environment Variables

No environment variables are required to start the application. The following can be used to configure the runtime if needed:

| Variable | Description | Default |
|---|---|---|
| *(none currently required)* | | |

## Port

| Port | Protocol | Description |
|---|---|---|
| `8000` | HTTP | FastAPI application served by Uvicorn |

## Health Check

```
GET http://localhost:8000/
```
Expected HTTP response code: `200`

## Secret Handling

For production deployments on AWS, manage any future secrets using:
- **ECS**: [AWS Secrets Manager integration with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
