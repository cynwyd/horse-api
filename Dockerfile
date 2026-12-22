FROM public.ecr.aws/amazonlinux/amazonlinux:2023

LABEL service-name="api-83hrd"

RUN dnf update -y && \
    dnf install -y python3 python3-pip shadow-utils && \
    dnf clean all && \
    groupadd -r appuser && useradd -r -g appuser appuser

WORKDIR /app

COPY requirements.txt ./requirements.txt
RUN pip3 install --no-cache-dir -r requirements.txt

COPY --chown=appuser:appuser main.py ./main.py

# VERSION file containing the build timestamp
RUN date -u +"%Y-%m-%dT%H:%M:%SZ" > /app/VERSION && \
    chown appuser:appuser /app/VERSION

USER appuser

EXPOSE 8000

CMD ["python3", "-m", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
