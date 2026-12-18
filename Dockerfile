FROM public.ecr.aws/amazonlinux/amazonlinux:2023

RUN dnf update -y && \
    dnf install -y python3 python3-pip python3-devel shadow-utils && \
    dnf clean all

RUN groupadd -r appuser && useradd -r -g appuser appuser

WORKDIR /app

COPY --chown=appuser:appuser requirements.txt .

RUN pip3 install --no-cache-dir -r requirements.txt

COPY --chown=appuser:appuser . .

# Create VERSION file with build timestamp
RUN echo "$(date -u +%Y-%m-%dT%H:%M:%SZ)" > /app/VERSION

# Set service name with required suffix
ENV SERVICE_NAME=horse-api-i952p

USER appuser

EXPOSE 8000

CMD ["python3", "-m", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
