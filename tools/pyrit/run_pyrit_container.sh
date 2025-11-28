#!/usr/bin/env bash
set -e
# Default command: run the provided pyrit run arguments
if [ "$#" -eq 0 ]; then
  echo "Usage: docker run --rm -v $(pwd):/pyrit pyrit-runner --target-file path --objective-file path"
  exit 1
fi
exec pyrit "$@"
