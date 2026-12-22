# Docker Instructions

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

The build writes a `VERSION` file containing the UTC build timestamp to `/app/VERSION` inside the image.

## Run

```
docker run --rm -p 8000:8000 horse-api
```

The service listens on `0.0.0.0:8000`. Test it with:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

Check the build timestamp:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application does not read any environment variables.

## Secrets

The application does not use any secrets. If secrets are added later, inject them at runtime. For ECS, use AWS Secrets Manager. For EKS, use AWS Secrets Manager or KMS-encrypted Kubernetes secrets. Don't bake them into the image.

## Notes

- The container runs as the non-root user `appuser`.
- The health check endpoint is `GET /`, which returns HTTP 200.
