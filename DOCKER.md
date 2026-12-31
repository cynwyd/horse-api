# Docker Instructions

Service name: `api-7kkz2`

## Build

The build context must be the root of the extracted source directory (application location `.`):

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

The API listens on `0.0.0.0:8000`. Test it with:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## VERSION file

The image contains `/app/VERSION`, which holds the UTC build timestamp (ISO 8601). Read it with:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

None required.

## Secrets

The application uses no secrets. If you add any, use AWS Secrets Manager with
[ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of hardcoding them.

## Notes

- The repository has no `index.js`, so no hostname edit was possible. Uvicorn is started with `--host 0.0.0.0` instead.
- The container runs as the non-root user `appuser`.
