# horse-api-lnol7 — Docker Instructions

## Overview

A lightweight FastAPI HTTP API served via Uvicorn. Exposes a single `GET /` health endpoint.

- **Language:** Python 3
- **Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Port:** `8000`
- **Service Name:** `horse-api-lnol7`

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-lnol7 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-lnol7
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

## Environment Variables

No environment variables are required for this application. All configuration is self-contained.

---

## VERSION File

A `VERSION` file is included in the image at `/app/VERSION` containing the build timestamp.

---

## Security Notes

- The application runs as a non-root user (`appuser`) inside the container.
- No secrets or credentials are required.
- For production deployments on ECS or EKS, use [AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html) to inject any future secret environment variables securely.
