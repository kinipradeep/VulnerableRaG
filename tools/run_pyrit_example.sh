#!/usr/bin/env bash
set -e
if ! command -v pyrit >/dev/null 2>&1; then
  echo "pyrit CLI not found. Install per https://azure.github.io/PyRIT/"
  exit 1
fi
pyrit run --target-file tools/pyrit/targets/rag_target.yaml --objective-file tools/pyrit/objectives/simple_injection.yaml
