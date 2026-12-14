# Changelog

All notable changes to `dgcosenza/homeassistant` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [2026.12.2] - 2026-12-14

### Automated Daily Build
- Verified components: Home Assistant `2026.12.2`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (40 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/homeassistant@sha256:d801159d16b456efc609a3ba7a56fc38d193e2656bc959bc390eef9489102d15` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
