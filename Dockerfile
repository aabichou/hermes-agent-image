FROM ghcr.io/paperclipinc/hermes-agent:v2026.5.29.2

# Fix the operator init-uv contract: the operator's init container copies
# pyproject.toml + uv.lock from /opt/venv-template/, but the upstream image
# doesn't ship them anywhere. We pull the real pyproject.toml from the
# hermes-agent repo and generate a matching uv.lock.
# See: https://github.com/paperclipinc/hermes-operator/issues/68

USER root
RUN mkdir -p /opt/venv-template

# Fetch the real pyproject.toml from upstream (v0.16.0 matches this image)
ADD https://raw.githubusercontent.com/NousResearch/hermes-agent/main/pyproject.toml /opt/venv-template/pyproject.toml

# Generate uv.lock from pyproject.toml. The image already has a uv-built venv
# at /opt/venv/ and the hermes-agent wheel installed. We run `uv lock` in a
# temp dir using the system python, then copy the result.
RUN cd /tmp && \
    cp /opt/venv-template/pyproject.toml . && \
    /opt/venv/bin/uv lock 2>&1 && \
    cp uv.lock /opt/venv-template/uv.lock && \
    rm -rf /tmp/pyproject.toml /tmp/uv.lock pyproject.toml uv.lock

RUN chown -R hermes:hermes /opt/venv-template
USER hermes
