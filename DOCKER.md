# Docker Instructions — horse-api-jtg9k

## Overview

A FastAPI REST API served by Uvicorn, containerized on Amazon Linux 2023.

- **Service name:** `horse-api-jtg9k`
- **Port:** `8000` (HTTP)
- **Health check:** `GET /` → HTTP 200

---

## Build

Run the following command from the root of the extracted source directory:

```bash
docker build -t horse-api-jtg9k .
```

---

## Run

```bash
docker run -p 8000:8000 horse-api-jtg9k
```

The API will be available at: [http://localhost:8000](http://localhost:8000)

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

## VERSION File

A `VERSION` file is embedded in the image at `/app/VERSION` and contains the UTC timestamp of the build:

```bash
docker run --rm horse-api-jtg9k cat /app/VERSION
```

---

## Environment Variables

No environment variables are required by this application.

---

## Secret Handling

For production deployments, use the following AWS-native secret management approaches:

- **ECS:** [Inject secrets via AWS Secrets Manager](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html)
- **EKS:** [Manage secrets via Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html)
