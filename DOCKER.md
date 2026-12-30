# horse-api Docker Instructions

FastAPI application served by uvicorn on Amazon Linux 2023 (Python 3).

## Build

The build context is the root of the extracted source directory (application location `.`):

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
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

- Port: 8000 (HTTP). Health check path: `/` (expects 200).
- The server binds to `0.0.0.0` so it is reachable from outside the container.
- The container runs as the non-root user `appuser`.
- A `VERSION` file with the image build timestamp (UTC) is at `/app/VERSION`.
- Service name: `api-s7kga`.

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
rather than baking them into the image.
