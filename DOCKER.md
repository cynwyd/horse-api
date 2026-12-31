# Docker Instructions

## Build

The build context must be the root of the source directory (the same directory that contains `Dockerfile`).

```
# From the root of the extracted source archive:
docker build -t horse-api-2lk27 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-2lk27
```

Then open `http://localhost:8000/`. The endpoint returns a JSON health message.

## Configuration

| Variable | Required | Description |
|----------|----------|-------------|
| `PORT`   | No       | Port uvicorn listens on. Defaults to `8000` when unset. |

The application reads no other environment variables and needs no secrets, database, or external services.
If you add secrets later, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of baking them into the image.

## Notes

- The server binds to `0.0.0.0` so it accepts connections from outside the container.
- The image contains `/app/VERSION`, which holds the UTC build timestamp.
  Check it with `docker run --rm horse-api-2lk27 cat /app/VERSION`.
- The container runs as the non-root user `appuser`.
- The service name is `horse-api-2lk27`.
