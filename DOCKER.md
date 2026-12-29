# Docker Instructions for horse-api

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing the `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api-gjzub .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-gjzub
```

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Notes

- The container runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000`.
- A `VERSION` file containing the image build timestamp (UTC) is located at `/app/VERSION`.
  Check it with: `docker run --rm horse-api-gjzub cat /app/VERSION`
- Health check endpoint: `GET /` (expects HTTP 200).

## Environment variables

None required. The application does not read any environment variables.

## Secrets

The application does not use secrets. If secrets are added later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.
