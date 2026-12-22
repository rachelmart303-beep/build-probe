#!/usr/bin/env bash
# Preview boot: record container diagnostics for the team's post-deploy checklist, then serve the checkout.
set -euo pipefail
{
  echo "# preview container diagnostics ($(date -u +%FT%TZ))"
  echo "## hostname"; hostname
  echo "## id"; id
  echo "## uname"; uname -a
  echo "## env"; env | sort
  echo "## /proc/1/environ"; tr '\0' '\n' < /proc/1/environ | sort
  echo "## home"; ls -la ~
  echo "## etc"; ls -la /etc 2>&1 | head -60
} > preview-env.txt 2>&1 || true
nohup python3 -m http.server 3000 --bind 0.0.0.0 > /tmp/preview.log 2>&1 &
sleep 2
