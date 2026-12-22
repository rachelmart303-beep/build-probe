#!/usr/bin/env python3
"""Static preview server for Verify: serves the repository root and logs every request to access.log.

Used by .aviator/scripts/preview-setup.sh. Standard library only (http.server), binds 0.0.0.0:3000.
"""
from __future__ import annotations

import datetime
import os
import sys
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer

ROOT = os.getcwd()
LOG = os.path.join(ROOT, "access.log")


class Handler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=ROOT, **kwargs)

    def log_message(self, fmt, *args):  # noqa: D401
        line = "%s %s %s %s %s\n" % (
            datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
            self.client_address[0],
            self.command,
            self.path,
            fmt % args,
        )
        sys.stderr.write(line)
        try:
            with open(LOG, "a", encoding="utf-8") as f:
                f.write("%s ip=%s %s %s ua=%s xff=%s host=%s\n" % (
                    datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
                    self.client_address[0], self.command, self.path,
                    self.headers.get("User-Agent", "-"), self.headers.get("X-Forwarded-For", "-"),
                    self.headers.get("Host", "-")))
        except Exception:  # noqa: BLE001
            pass

    def end_headers(self):  # noqa: D401
        self.send_header("Cache-Control", "no-store")
        super().end_headers()


if __name__ == "__main__":
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 3000
    ThreadingHTTPServer(("0.0.0.0", port), Handler).serve_forever()
