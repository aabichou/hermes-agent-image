FROM ghcr.io/paperclipinc/hermes-agent:v2026.5.29.2

# Fix the operator init-uv contract: the operator's init container needs
# - pyproject.toml + uv.lock at /opt/venv-template/
# - uv binary available
# The upstream image ships neither.
# See: https://github.com/paperclipinc/hermes-operator/issues/68

USER root

# Install uv
ADD https://astral.sh/uv/install.sh /tmp/uv-install.sh
RUN sh /tmp/uv-install.sh && rm /tmp/uv-install.sh
ENV PATH="/root/.local/bin:$PATH"

# Fetch real pyproject.toml from upstream (v0.16.0 matches this image tag)
RUN mkdir -p /opt/venv-template
ADD https://raw.githubusercontent.com/NousResearch/hermes-agent/main/pyproject.toml /opt/venv-template/pyproject.toml

# Generate uv.lock from pyproject.toml
RUN cd /tmp && \
    cp /opt/venv-template/pyproject.toml . && \
    /root/.local/bin/uv lock && \
    cp uv.lock /opt/venv-template/uv.lock && \
    rm -rf /tmp/pyproject.toml /tmp/uv.lock pyproject.toml uv.lock

# Make uv available to the hermes user
RUN cp /root/.local/bin/uv /usr/local/bin/uv && \
    chown -R hermes:hermes /opt/venv-template

USER hermes
