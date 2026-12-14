# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and the latest verified upstream Home Assistant release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/homeassistant-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, entrypoint, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in Home Assistant itself should also be reported upstream via <https://github.com/home-assistant/core/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `homeassistant` (`1000:1000`), verified with `--cap-drop ALL` and `no-new-privileges:true`.

## Hardening recommendations

* Pin production deployments by `@sha256:<digest>`.
* Keep Home Assistant behind TLS termination or private VPN; enable MFA for every user.
* Optional hardware exceptions (`--network host` for mDNS/SSDP, `--device /dev/ttyUSB0` for Zigbee/Z-Wave sticks, D-Bus socket for Bluetooth) should be enabled only when required.
