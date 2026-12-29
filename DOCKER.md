# Docker instructions for horse-api-l8dr5

FastAPI service (Python 3, Uvicorn) listening on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api-l8dr5 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-l8dr5
```

Test the service:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Notes

- The image contains a `/app/VERSION` file with the UTC timestamp of the image build.
  Check it with `docker run --rm horse-api-l8dr5 cat /app/VERSION`.
- The server binds to `0.0.0.0:8000` so it is reachable from outside the container.
- The container runs as the non-root user `appuser`.

## Environment variables

The application does not read any environment variables.

## Secrets

The application does not need secrets. If you add some later, use
[AWS Secrets Manager with ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
(Secrets Manager or KMS encryption). Do not hardcode secrets in the image.
