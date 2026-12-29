# syntax=docker/dockerfile:1.7

ARG PYTHON_BASE=python:3.15.3-slim-trixie@sha256:b70a7fb3e60ceaf202ec9643be7d05cfddd334840ec58c54cda64242d743e41d
ARG HA_VERSION=2026.12.2

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/homeassistant-docker"

# ---- Stage 1: build Home Assistant Core venv on Python 3.14 + Debian 13 ----
FROM ${PYTHON_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG HA_VERSION
ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        autoconf \
        build-essential \
        ca-certificates \
        cmake \
        curl \
        git \
        libffi-dev \
        libjpeg62-turbo-dev \
        libpcap-dev \
        libssl-dev \
        libturbojpeg0-dev \
        libxml2-dev \
        libxslt1-dev \
        pkg-config \
        zlib1g-dev; \
    rm -rf /var/lib/apt/lists/*; \
    install -d /tmp/ha/homeassistant; \
    curl -fsSL "https://raw.githubusercontent.com/home-assistant/core/${HA_VERSION}/requirements.txt" -o /tmp/ha/requirements.txt; \
    curl -fsSL "https://raw.githubusercontent.com/home-assistant/core/${HA_VERSION}/homeassistant/package_constraints.txt" -o /tmp/ha/homeassistant/package_constraints.txt; \
    python3 -m venv /opt/homeassistant/.venv; \
    /opt/homeassistant/.venv/bin/pip install --no-cache-dir --upgrade pip setuptools wheel uv; \
    /opt/homeassistant/.venv/bin/uv pip install --python /opt/homeassistant/.venv/bin/python --no-cache \
        -r /tmp/ha/requirements.txt \
        "homeassistant==${HA_VERSION}" \
        "urllib3>=2.8.0"; \
    /opt/homeassistant/.venv/bin/python -c 'import json, pathlib, homeassistant; from homeassistant.auth.mfa_modules import totp; root = pathlib.Path(homeassistant.__file__).parent; reqs = list(totp.REQUIREMENTS); [reqs.extend(json.loads((root / "components" / c / "manifest.json").read_text()).get("requirements", [])) for c in ("frontend", "recorder", "conversation", "image_upload", "assist_pipeline", "mobile_app") if (root / "components" / c / "manifest.json").exists()]; pathlib.Path("/tmp/ha/core_extra.txt").write_text("\n".join(dict.fromkeys(reqs)) + "\n")'; \
    /opt/homeassistant/.venv/bin/uv pip install --python /opt/homeassistant/.venv/bin/python --no-cache \
        -c /tmp/ha/homeassistant/package_constraints.txt \
        -r /tmp/ha/core_extra.txt; \
    /opt/homeassistant/.venv/bin/pip uninstall -y pip setuptools wheel uv || true; \
    rm -rf /opt/homeassistant/.venv/bin/pip* /opt/homeassistant/.venv/bin/uv* /root/.cache /tmp/ha

# ---- Stage 2: hardened, rootless Python 3.14 + Debian 13 runtime -----------
FROM ${PYTHON_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        ffmpeg \
        iputils-ping \
        libjpeg62-turbo \
        libpcap0.8t64 \
        libssl3t64 \
        libturbojpeg0 \
        libxml2 \
        libxslt1.1 \
        tini \
        tzdata \
        zlib1g; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* \
        /usr/local/lib/python3.15/site-packages/pip* \
        /usr/local/bin/pip*; \
    groupadd --gid 1000 homeassistant; \
    useradd --uid 1000 --gid 1000 --home-dir /config --create-home --shell /usr/sbin/nologin homeassistant

COPY --from=builder /opt/homeassistant/.venv/ /opt/homeassistant/.venv/

RUN /opt/homeassistant/.venv/bin/hass --version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG HA_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/opt/homeassistant/.venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    TZ=Etc/UTC \
    HOME=/config \
    UV_CACHE_DIR=/tmp/uv-cache

WORKDIR /config
VOLUME ["/config"]
EXPOSE 8123/tcp

USER homeassistant

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8123/manifest.json"]

ENTRYPOINT ["/usr/bin/tini", "--", "/opt/homeassistant/.venv/bin/hass"]
CMD ["--config", "/config"]

LABEL org.opencontainers.image.title="Home Assistant Container (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Home Assistant Container built on Debian 13 (trixie-slim) and Python 3.14, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/homeassistant" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${HA_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="Apache-2.0 AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="python:3.14-slim-trixie" \
      io.github.dgcosenza.homeassistant.upstream_version="${HA_VERSION}"
