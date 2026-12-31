# horse-api (service name: horse-api-xmaj9)

FastAPI application served by Uvicorn on port 8000.

## Build

The build context must be the root of the extracted source directory (the directory containing `Dockerfile`, `main.py`, and `requirements.txt`).

```
# From the root of the extracted source archive:
docker build -t horse-api-xmaj9 .
```

## Run

```
docker run --rm -p 8000:8000 horse-api-xmaj9
```

Test the service:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## Details

- Base image: `public.ecr.aws/amazonlinux/amazonlinux:2023` with Python 3.
- The application runs as the non-root user `appuser`.
- Uvicorn binds to `0.0.0.0:8000` so it accepts connections from outside the container.
- A `VERSION` file containing the UTC build timestamp is written to `/app/VERSION` in the image.
  Check it with `docker run --rm horse-api-xmaj9 cat /app/VERSION`.
- Health check endpoint: `GET /` returns HTTP 200.

## Environment variables

The application does not read any environment variables.

## Secrets

The application has no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
or [Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
instead of baking values into the image.

## Notes

- The repository has no `index.js` file, so there was no `127.0.0.1` hostname to change. The Uvicorn start command binds to `0.0.0.0` instead.
