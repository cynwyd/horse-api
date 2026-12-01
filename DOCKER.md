# Docker Build and Run Instructions

## Service: horse-api-amat5

A FastAPI-based REST API served by Uvicorn on port 8000.

---

## Prerequisites

- Docker installed and running

---

## Build

From the root of the extracted source directory:

```bash
docker build -t horse-api-amat5 .
```

To embed a specific build timestamp in the VERSION file:

```bash
docker build --build-arg BUILD_TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ") -t horse-api-amat5 .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-amat5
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

No required environment variables. The application has no external dependencies (database, cache, messaging).

---

## Exposed Ports

| Port | Protocol | Description                        |
|------|----------|------------------------------------|
| 8000 | HTTP     | FastAPI application via Uvicorn    |

---

## Notes

- The container runs as a non-root user (`appuser`) for security.
- A `VERSION` file is generated at build time containing the build timestamp.
- For secret management in ECS, use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html).
- For secret management in EKS, use [AWS Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
