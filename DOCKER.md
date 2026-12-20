# Docker Instructions

Service name: `api-42et1`

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t api-42et1 .
```

The build writes the build timestamp (UTC, ISO 8601) to `/app/VERSION` in the image.

## Run

```
docker run --rm -p 8000:8000 api-42et1
```

The application listens on `0.0.0.0:8000`.

## Verify

```
curl http://localhost:8000/
docker run --rm --entrypoint cat api-42et1 /app/VERSION
```

Expected response from `/`:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Environment variables

The application does not require any environment variables.

## Secrets

The application does not use secrets. If you add secrets later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.
