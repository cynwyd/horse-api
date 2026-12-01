# horse-api-ttr0k — Docker Build & Run Guide

## Overview

A FastAPI-based HTTP API service running on Python 3 with Uvicorn as the ASGI server.

| Property        | Value                  |
|-----------------|------------------------|
| **Service Name**| `horse-api-ttr0k`      |
| **Language**    | Python 3               |
| **Framework**   | FastAPI 0.111.0        |
| **Server**      | Uvicorn 0.30.1         |
| **Port**        | `8000`                 |
| **Base Image**  | Amazon Linux 2023      |

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-ttr0k .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-ttr0k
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

No environment variables are required to run this application. Environment variables will be injected at deployment time via ECS task definitions or Kubernetes manifests.

---

## Secrets Handling

For production deployments, use:
- **ECS**: [Secrets Manager integration for ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS**: [Secrets Manager or KMS encryption for EKS](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- A `VERSION` file is included in the image at `/app/VERSION` with the build timestamp.
- Uvicorn binds to `0.0.0.0:8000` to accept connections from all interfaces inside the container.
