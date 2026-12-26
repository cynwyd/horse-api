# horse-api (horse-api-yeli5) - Docker instructions

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-yeli5 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-yeli5
```

The server listens on `0.0.0.0:8000`. Test it with:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Version file

A `VERSION` file containing the UTC build timestamp is generated during the image build at `/app/VERSION`:

```
docker run --rm horse-api-yeli5 cat /app/VERSION
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Notes

- The container runs as the non-root user `appuser`.
- Health check endpoint: `GET /` (expects HTTP 200).
