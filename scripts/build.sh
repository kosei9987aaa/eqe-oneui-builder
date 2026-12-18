#!/usr/bin/env bash
# eqe One UI 7 blob-free builder — WIP skeleton.
# Validates inputs, then STOPS: patch set extraction is incomplete
# (docs/BLOCKERS.md #2). It will not produce a flashable image yet.
set -euo pipefail
DONOR=""; VENDOR=""
while [ $# -gt 0 ]; do
  case "$1" in
    --donor) DONOR="$2"; shift 2;;
    --vendor) VENDOR="$2"; shift 2;;
    *) echo "unknown arg: $1" >&2; exit 2;;
  esac
done
[ -n "$DONOR" ] && [ -d "$DONOR" ] || { echo "ERROR: --donor <dm3q dump dir> required" >&2; exit 1; }
[ -n "$VENDOR" ] && [ -d "$VENDOR" ] || { echo "ERROR: --vendor <eqe vendor dir> required" >&2; exit 1; }
for d in system product system_ext; do
  [ -d "$DONOR/$d" ] || { echo "ERROR: donor missing $d/ — expected extracted dump" >&2; exit 1; }
done
echo "Inputs look structurally OK."
echo "STOP: patch set not yet extracted; no image produced. See docs/BLOCKERS.md"
exit 3
