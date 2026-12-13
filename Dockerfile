# Render: builds the always-on system from rul-live.tar.gz, which holds every folder of the package in
# one file (GitHub's web upload cannot always upload folders).
FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1 PIP_NO_CACHE_DIR=1 PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PORT=8080 RUL_DB=/tmp/rul-live/cloud.db

WORKDIR /app
COPY rul-live.tar.gz /tmp/
RUN tar -xzf /tmp/rul-live.tar.gz -C /tmp \
 && cp -r /tmp/rul-live/. /app/ \
 && rm -rf /tmp/rul-live /tmp/rul-live.tar.gz \
 && pip install -r requirements-live.txt \
 && useradd --create-home --uid 10001 app && chown -R app /app
USER app

EXPOSE 8080
CMD ["python", "-m", "live.run"]
