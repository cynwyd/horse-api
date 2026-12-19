# horse-api Docker Instructions

FastAPI application served by uvicorn on port 8000.

## Build

Run from the root of the extracted source archive (the build context):

```
docker build -t horse-api .
```

## Run

```
docker run --rm -p 8000:8000 horse-api
```

Test the application:

```
curl http://localhost:8000/
```

Expected response:

```
{"status":"healthy","message":"Hello from inside the container!"}
```

## VERSION file

The image contains a `/app/VERSION` file holding the UTC timestamp of the image build (ISO 8601). To read it:

```
docker run --rm horse-api cat /app/VERSION
```

## Environment variables

The application requires no environment variables.

## Secrets

The application uses no secrets. If secrets are added later, use AWS Secrets Manager with
[Amazon ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) or
[Amazon EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html) instead of embedding values in the image.

## Health check

`GET /` returns HTTP 200.
