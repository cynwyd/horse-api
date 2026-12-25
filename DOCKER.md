# Running the api-90vci Docker image

## Build

The build context must be the root of the extracted source directory.

```
# From the root of the extracted source archive:
docker build -t api-90vci .
```

## Run

```
docker run --rm -p 8000:8000 api-90vci
```

The app listens on `0.0.0.0:8000`. Test it with:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Notes

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3 and uvicorn.
- The container runs as the non-root user `appuser`.
- A `/app/VERSION` file containing the UTC build timestamp is baked into the image at build time. To read it, run `docker run --rm api-90vci cat /app/VERSION`.
- Health check endpoint: `GET /` returns HTTP 200.
- Required environment variables: none.
- Secrets: the application uses none. If you add any, inject them with AWS Secrets Manager through ECS (https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or EKS (https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html). Don't bake them into the image.
