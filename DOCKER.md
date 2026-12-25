# horse-api (service name: horse-api-1yuye)

FastAPI application served with Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Notes

- The server binds to `0.0.0.0:8000` inside the container.
- A `/app/VERSION` file holds the UTC timestamp of the image build.
- The container runs as the non-root user `appuser`.
- No environment variables, secrets, or persistent volumes are required.
- Health check endpoint: `GET /` (expects HTTP 200).
- For any secrets added in the future, use AWS Secrets Manager with ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
