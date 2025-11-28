#!/usr/bin/env bash
set -e
if [ ! -d .git ]; then
git init
git add .
git commit -m "Initial RAG/CAG training repo - vulnerable & hardened endpoints, admin UI"
else
 echo "Git repo already initialized"
fi
