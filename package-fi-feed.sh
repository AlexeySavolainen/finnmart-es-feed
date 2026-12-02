#!/usr/bin/env bash
set -euo pipefail

xml="$1/vuodevaatteet-fi-production-candidate.xml"
if [[ -f "$xml" ]]; then
  gzip -n -f -- "$xml"
fi
gzip -t -- "$xml.gz"
