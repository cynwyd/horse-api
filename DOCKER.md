# Docker Instructions — horse-api-19j7o

## Overview

This is a Python FastAPI application served by Uvicorn on port **8000**.

A `VERSION` file containing the build timestamp (UTC, ISO 8601) is generated at image build time and stored at `/app/VERSION`.

---

## Build

Run the following command from the root of the extracted source directory:

```bash
# From the root of the extracted source archive:
docker build -t horse-api-19j7o .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-19j7o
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

No environment variables are required to start the application. All configuration is self-contained.

---

## Secret Handling

For production deployments, use the following AWS-native secret management approaches:

- **ECS:** Inject secrets via [AWS Secrets Manager integration in ECS task definitions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** Use [Secrets Manager or KMS encryption for Kubernetes secrets](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- Uvicorn is bound to `0.0.0.0:8000` to accept connections from outside the container.
- The `VERSION` file at `/app/VERSION` contains the UTC timestamp of when the image was built.
