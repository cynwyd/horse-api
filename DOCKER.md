# horse-api-3jxb0 - Docker Instructions

FastAPI service (Python 3, Uvicorn) listening on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-3jxb0 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-3jxb0
```

Test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Notes

- The application listens on `0.0.0.0:8000` inside the container.
- A `VERSION` file with the build timestamp (UTC) is created at `/app/VERSION` at image build time.
- The container runs as the non-root user `appuser`.
- Health check endpoint: `GET /` (HTTP 200).

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of baking them into the image.
