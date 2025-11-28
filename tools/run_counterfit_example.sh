#!/usr/bin/env bash
set -e
if ! command -v counterfit >/dev/null 2>&1; then
  echo "counterfit CLI not found. Install per https://github.com/Azure/counterfit"
  exit 1
fi
counterfit --non-interactive target create --from-file tools/counterfit/targets/rag_target.json
