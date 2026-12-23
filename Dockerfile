# syntax=docker/dockerfile:1
FROM eeacms/plone-backend:6.1.7-4

ARG EGGREPO_URL=https://eggrepo.eea.europa.eu/simple

COPY requirements.txt constraints.txt /app/
# Disable Zope's built-in XML-RPC support (enable-xmlrpc, Zope >= 5.13): it is
# not used. Set at build time in every Zope configuration the entrypoint may
# pick, because etc/zope.conf.d is appended at runtime and the root
# filesystem may be read-only in Kubernetes.
RUN /app/bin/pip install --no-cache-dir \
    --extra-index-url "${EGGREPO_URL}" \
    -r /app/requirements.txt \
    -c /app/constraints.txt \
 && sed -i '/^default-zpublisher-encoding /a enable-xmlrpc off' /app/etc/*.conf \
 && grep -L '^enable-xmlrpc off' $(grep -l '^default-zpublisher-encoding ' /app/etc/*.conf) | (! grep .) \
 && find /app -not -user plone -exec chown plone:plone {} \+

ENV ZCML="eea.waterhub.policy"

LABEL org.opencontainers.image.title="WaterHub backend" \
      org.opencontainers.image.description="Plone 6 backend for WaterHub"

# Run as the image's "plone" user (500:500) by default, also when the pod
# spec sets no runAsUser (cron jobs, debug pods).
USER 500:500
