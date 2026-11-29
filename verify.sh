#!/usr/bin/env bash
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/docs/evidence"
LOG="$ROOT/docs/evidence/verification-$(date +%Y%m%d-%H%M%S).txt"
exec > >(tee "$LOG") 2>&1
printf 'Verification started: %s\n' "$(date '+%Y-%m-%dT%H:%M:%S%z')"
failed=0
printf '\n=== External GET /health ===\n'
curl --connect-timeout 10 --max-time 25 --fail-with-body -i http://3.39.223.108/health || failed=1
printf '\n=== SSH and server checks ===\n'
ssh -o ConnectTimeout=15 -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile="$ROOT/.private/known_hosts" -i "$ROOT/.private/codyssey-lab-key.pem" ec2-user@3.39.223.108 'bash -s' <<'REMOTE' || failed=1
set -euxo pipefail
hostname
cloud-init status --wait
systemctl is-active nginx
curl --fail -i http://localhost/
curl --fail -i http://localhost/health
curl --fail -I --max-time 20 https://example.com
sudo tail -n 20 /var/log/nginx/access.log
REMOTE
printf '\nSaved: %s\n' "$LOG"
if [ "$failed" -ne 0 ]; then printf 'Some checks failed. Keep this log for troubleshooting.\n'; exit 1; fi
printf 'Commands completed; confirm HTTP 200 and OK in the output.\n'
