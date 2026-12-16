FROM public.ecr.aws/amazonlinux/amazonlinux:2023

# Install Python and pip
RUN dnf update -y && \
    dnf install -y python3 python3-pip python3-devel && \
    dnf clean all

# Create appuser
RUN dnf install -y shadow-utils && \
    groupadd -r appuser && useradd -r -g appuser appuser

WORKDIR /app

# Copy and install dependencies
COPY --chown=appuser:appuser requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

# Copy application source
COPY --chown=appuser:appuser . .

# Include VERSION file with build timestamp
RUN date -u +"%Y-%m-%dT%H:%M:%SZ" > /app/VERSION

# Fix ownership of VERSION file
RUN chown appuser:appuser /app/VERSION

USER appuser

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
