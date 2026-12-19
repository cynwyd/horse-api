# Running horse-api in Docker

FastAPI application served by uvicorn on port 8000. The image contains a `/app/VERSION` file with the UTC build timestamp.

## Build

```
# From the root of the extracted source archive:
docker build -t horse-api-snrko .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-snrko
```

Test: `curl http://localhost:8000/`

## Check the version file

```
docker run --rm --entrypoint cat horse-api-snrko /app/VERSION
```

## Notes

- Service name: `api-snrko`
- The application binds to `0.0.0.0:8000`.
- No environment variables are required.
- Health check endpoint: `GET /` (expects HTTP 200).
- The repository has no `index.js`. The 0.0.0.0 binding is set in the uvicorn start command instead.
- If secrets are added later, use AWS Secrets Manager with [ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or [EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) rather than baking them into the image.
