#!/usr/bin/env bash
# Smoke test for dgcosenza/homeassistant.
# Verifies rootless + read-only + cap_drop ALL startup (uid 1000),
# HTTP /manifest.json healthcheck, onboarding UI, and hass --version.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/homeassistant:latest}}"
NAME="${NAME:-ha-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless + read-only run (uid 1000, cap_drop ALL)"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /config:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:uid=1000,gid=1000,mode=1777,size=128m \
  "$IMAGE"

for _ in $(seq 1 60); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" != "healthy" ]; then
  docker logs "$NAME"
  exit 1
fi
test "$(docker exec "$NAME" id -u)" = "1000"

MANIFEST="$(docker exec "$NAME" curl -fsS http://127.0.0.1:8123/manifest.json)"
grep -q "Home Assistant" <<< "$MANIFEST"
docker exec "$NAME" hass --version
echo "Smoke test passed."
