# Docker Instructions — horse-api-ggyg2

## Overview

A minimal FastAPI HTTP API served by Uvicorn. The image includes a `VERSION` file at `/app/VERSION` containing the build timestamp.

- **Language:** Python 3
- **Framework:** FastAPI
- **Server:** Uvicorn (ASGI)
- **Port:** `8000`
- **Service Name:** `horse-api-ggyg2`

---

## Build

Build the image from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-ggyg2 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-ggyg2
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

---

## Health Check

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## VERSION File

The image includes a `/app/VERSION` file containing the UTC timestamp of when the image was built:

```bash
docker run --rm horse-api-ggyg2 cat /app/VERSION
```

---

## Environment Variables

No environment variables are required to run this application. If needed in the future, inject them at runtime:

```bash
docker run -p 8000:8000 \
  -e MY_ENV_VAR=value \
  horse-api-ggyg2
```

For production deployments on ECS or EKS, manage secrets using:
- **ECS:** [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- No `index.js` file was found in this repository; the hostname update instruction was not applicable.
