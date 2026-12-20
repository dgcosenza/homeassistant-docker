# Home Assistant for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/homeassistant-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/homeassistant-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18148/badge)](https://www.bestpractices.dev/projects/18148)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fhomeassistant%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fhomeassistant%2Fsupply-chain.json)](https://github.com/dgcosenza/homeassistant-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fhomeassistant%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/homeassistant-docker?label=version&logo=github)](https://github.com/dgcosenza/homeassistant-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/homeassistant-docker?label=released&logo=github)](https://github.com/dgcosenza/homeassistant-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/homeassistant-docker?logo=github)](https://github.com/dgcosenza/homeassistant-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/homeassistant?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/homeassistant)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/homeassistant/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/homeassistant)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/pkgs/container/homeassistant)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/homeassistant-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-Apache--2.0-green?logo=opensourceinitiative&logoColor=white)](https://github.com/home-assistant/core/blob/dev/LICENSE.md)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/homeassistant-docker?logo=github)](https://github.com/dgcosenza/homeassistant-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

A hardened, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Home Assistant Container](https://www.home-assistant.io/) built on Python 3.14 with `uv` for fast integration dependency installation. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/homeassistant`](https://hub.docker.com/r/dgcosenza/homeassistant)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/homeassistant`](https://github.com/dgcosenza/homeassistant-docker/pkgs/container/homeassistant) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/homeassistant`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/homeassistant-docker`](https://github.com/dgcosenza/homeassistant-docker)
- **Upstream Application:** [`home-assistant/core`](https://www.home-assistant.io/) (`Apache-2.0`)

---

## Overview

`dgcosenza/homeassistant` packages official Home Assistant Core releases on Debian 13 + Python 3.14 for `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER homeassistant` (`1000:1000`) under `tini`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Transparent hardware exceptions:** Optional local-discovery (`--network host`), USB Zigbee/Z-Wave sticks (`--device /dev/ttyUSB0`), and Bluetooth D-Bus mounts are opt-in and never required by default.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Home Assistant | `2026.12.3` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 646.3 MB, arm64: 635.1 MB` |
| Last verified build (UTC) | `2026-12-20` |
| Published multi-arch digest | `dgcosenza/homeassistant@sha256:168dc2f6aeb3aed814ef62af4dcc517d549add5e32dd336c2c6a334ad6dc4bff` |
| GHCR mirror | `ghcr.io/dgcosenza/homeassistant@sha256:168dc2f6aeb3aed814ef62af4dcc517d549add5e32dd336c2c6a334ad6dc4bff` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/homeassistant@sha256:168dc2f6aeb3aed814ef62af4dcc517d549add5e32dd336c2c6a334ad6dc4bff` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (45 upstream-unfixed) |

**Recent upstream changes:**
- Bump aioswitcher to 6.8.1 ([@thecode] - [#197797]) ([switcher_kis docs]) (dependency)
- Name the wake word to the Voice app only when it can verify it ([@synesthesiam] - [#196758]) ([voice_support docs])
- Only add PLAY_MEDIA to appropriate devices in Alexa Devices ([@jamesonuk] - [#196967]) ([alexa_devices docs])
- Switch brightness property between LogoLED and LightLED ([@dgomes] - [#196879]) ([v2c docs])
- Skip template section with a blueprint error ([@emontnemery] - [#197671]) ([template docs])

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-0799`, `CVE-2026-109089`, `CVE-2026-109090`, `CVE-2026-113351`, `CVE-2026-115490`, `CVE-2026-115506`, `CVE-2026-116375`, `CVE-2026-117610`, `CVE-2026-118370` (+35 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/homeassistant`), **GHCR** (`ghcr.io/dgcosenza/homeassistant`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/homeassistant`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/homeassistant-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `2026.12.2-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `2026.12.2`) | Moving | Latest Debian 13 rebuild of that Home Assistant release. |
| `2026` | Moving | Latest verified Home Assistant 2026.x build. |
| `latest` | Moving | Latest verified Home Assistant build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays — see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/homeassistant:2026.12.2@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/homeassistant:2026.12.2@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/homeassistant:2026.12.2@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`/manifest.json` + `hass --version` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`/manifest.json` + `hass --version` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name homeassistant \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:uid=1000,gid=1000,mode=1777,size=128m \
  -v ha_config:/config \
  -p 8123:8123 \
  dgcosenza/homeassistant:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/homeassistant-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports, Volumes & Optional Hardware Exceptions

| Resource | Details | Purpose |
| --- | --- | --- |
| `8123/tcp` | HTTP Web UI & API | Home Assistant UI and REST/WebSocket API |
| `/config` | Owner `homeassistant:homeassistant` (`1000:1000`) | Configuration YAML, SQLite recorder DB, and integration packages |
| `--network host` | Optional | Required only for local mDNS / SSDP / HomeKit auto-discovery |
| `--device /dev/ttyUSB0` | Optional | USB Zigbee / Z-Wave / Thread radio coordinators (add matching `dialout` group via `--group-add`) |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8123/manifest.json"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/homeassistant-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/homeassistant:latest

gh attestation verify oci://ghcr.io/dgcosenza/homeassistant:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/homeassistant-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/homeassistant-docker.git
cd homeassistant-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/homeassistant:local \
  .

./tests/smoke.sh dgcosenza/homeassistant:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/homeassistant-docker/blob/main/LICENSE) — copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (Home Assistant):** `Apache-2.0` — see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/homeassistant-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/home-assistant/core/blob/dev/LICENSE.md).
