# syntax=docker/dockerfile:1
FROM eeacms/plone-backend:6.1.7-3

ARG EGGREPO_URL=https://eggrepo.eea.europa.eu/simple

COPY requirements.txt constraints.txt /app/
RUN /app/bin/pip install --no-cache-dir \
    --extra-index-url "${EGGREPO_URL}" \
    -r /app/requirements.txt \
    -c /app/constraints.txt \
 && find /app -not -user plone -exec chown plone:plone {} \+

ENV ZCML="eea.waterhub.policy"

LABEL org.opencontainers.image.title="WaterHub backend" \
      org.opencontainers.image.description="Plone 6 backend for WaterHub"

# Run as the image's "plone" user (500:500) by default, also when the pod
# spec sets no runAsUser (cron jobs, debug pods).
USER 500:500
