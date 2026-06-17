FROM ghcr.io/paperclipinc/hermes-agent:v2026.5.29.2

# Fix the operator init-uv contract: the operator copies from /opt/venv-template/
# but upstream only has files at /opt/venv/.
# See: https://github.com/paperclipinc/hermes-operator/issues/68
USER root
RUN mkdir -p /opt/venv-template && \
    if [ -f /opt/venv/pyproject.toml ]; then \
        cp /opt/venv/pyproject.toml /opt/venv-template/; \
    fi && \
    if [ -f /opt/venv/uv.lock ]; then \
        cp /opt/venv/uv.lock /opt/venv-template/; \
    fi && \
    chown -R hermes:hermes /opt/venv-template
USER hermes
