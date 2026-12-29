# Docker Instructions

## Build

The build context must be the root of the extracted source directory (the application location is `.`).

```
# From the root of the extracted source archive:
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

The service listens on `0.0.0.0:8000`. Test it with:

```
curl http://localhost:8000/
```

Expected response: `{"status":"healthy","message":"Hello from inside the container!"}`

## Notes

- A `VERSION` file containing the image build timestamp (UTC) is located at `/app/VERSION` in the image.
- The container runs as a non-root user (`appuser`).
- The application does not require any environment variables.
- Service name: `api-ky1fq`.
- For any secrets added in the future, use AWS Secrets Manager with ECS
  (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS
  (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
