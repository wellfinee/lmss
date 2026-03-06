# studiumx_main/Dockerfile
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1     PYTHONUNBUFFERED=1

WORKDIR /app

# deps
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

# app
COPY . /app

# non-root (optional but recommended)
RUN useradd -m appuser && chown -R appuser:appuser /app
USER appuser

# gunicorn port
EXPOSE 8000

# entrypoint will run migrate/collectstatic then start gunicorn
CMD ["bash", "/app/scripts/entrypoint.sh"]
