#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

pip install -e '.[all]' pytest --break-system-packages --ignore-installed --quiet
