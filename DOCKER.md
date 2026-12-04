# Docker Instructions — horse-api-phkdz

## Overview

This is a FastAPI-based REST API served by Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-phkdz`
- **Port:** `8000` (HTTP)
- **Health check endpoint:** `GET /` → `{"status": "healthy", ...}`
- **Runs as:** `appuser` (non-root)

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-phkdz .
```

To include a VERSION file with a build timestamp:

```bash
docker build --build-arg BUILD_TIMESTAMP="$(date -u +"%Y-%m-%dT%H:%M:%SZ")" -t horse-api-phkdz .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-phkdz
```

---

## Verify

```bash
curl http://localhost:8000/
```

Expected response:

```json
{"status": "healthy", "message": "Hello from inside the container!"}
```

---

## Environment Variables

No environment variables are required to start the application. The following can be optionally provided at runtime:

| Variable | Description | Default |
|---|---|---|
| *(none required)* | — | — |

---

## Secret Handling

For production deployments, use:
- **ECS:** [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The `VERSION` file at `/app/VERSION` is written at build time via the `BUILD_TIMESTAMP` build argument.
- The `index.js` hostname instruction was noted but no `index.js` exists in this repository. Uvicorn is configured to bind to `0.0.0.0` directly in the `CMD` instruction.
