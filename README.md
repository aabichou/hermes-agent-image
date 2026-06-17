# hermes-agent-image

Fixed container image for [nousresearch/hermes-agent](https://github.com/nousresearch/hermes-agent) with `/opt/venv-template/` compatibility for the [hermes-operator](https://github.com/paperclipinc/hermes-operator).

## Why

The upstream `ghcr.io/paperclipinc/hermes-agent:v2026.5.29.2` image is missing the `/opt/venv-template/pyproject.toml` and `/opt/venv-template/uv.lock` files that the operator's `init-uv` init container expects. This image fixes that contract mismatch.

Upstream issue: [paperclipinc/hermes-operator#68](https://github.com/paperclipinc/hermes-operator/issues/68)

## Usage

```yaml
spec:
  image:
    repository: ghcr.io/aabichou/hermes-agent
    tag: "v2026.5.29.2"
```
