#!/usr/bin/env bash
set -euo pipefail
# finalize_and_push.sh
# Usage:
#   ./finalize_and_push.sh -r repo-name -o owner-or-org [-p private] [-d "Description"] [-b main] [-m "Initial commit message"]
#
# If `gh` CLI is installed and the user is authenticated, the script will create the GitHub repo and push.
# Otherwise it will initialize a git repo ready for the user to create a remote and push manually.
#
REPO_NAME=""
OWNER=""
PRIVATE=false
DESCRIPTION="RAG & CAG LLM training repo"
BRANCH="main"
COMMIT_MSG="Initial commit - RAG/CAG training repo"

while getopts "r:o:d:b:m:ph" opt; do
  case ${opt} in
    r) REPO_NAME="$OPTARG" ;;
    o) OWNER="$OPTARG" ;;
    d) DESCRIPTION="$OPTARG" ;;
    b) BRANCH="$OPTARG" ;;
    m) COMMIT_MSG="$OPTARG" ;;
    p) PRIVATE=true ;;
    h) echo "Usage: $0 -r repo-name -o owner [-p] [-d description] [-b branch] [-m commit-msg]"; exit 0 ;;
    *) echo "Invalid option"; exit 1 ;;
  esac
done

if [ -z "$REPO_NAME" ]; then
  echo "Error: repo name (-r) is required"
  exit 1
fi

# cd to script location (repo root)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

if [ ! -d .git ]; then
  git init -b "$BRANCH"
  git add .
  git commit -m "$COMMIT_MSG"
else
  echo "Git repo already initialized"
fi

# check for gh CLI
if command -v gh >/dev/null 2>&1; then
  echo "gh CLI found. Attempting to create GitHub repo..."
  # if OWNER provided, create under owner/org; otherwise user account
  if [ -n "$OWNER" ]; then
    if [ "$PRIVATE" = true ]; then
      gh repo create "$OWNER/$REPO_NAME" --private --description "$DESCRIPTION" --confirm || true
    else
      gh repo create "$OWNER/$REPO_NAME" --public --description "$DESCRIPTION" --confirm || true
    fi
    REMOTE_URL="git@github.com:${OWNER}/${REPO_NAME}.git"
  else
    if [ "$PRIVATE" = true ]; then
      gh repo create "$REPO_NAME" --private --description "$DESCRIPTION" --confirm || true
    else
      gh repo create "$REPO_NAME" --public --description "$DESCRIPTION" --confirm || true
    fi
    USER=$(gh api user --jq .login)
    REMOTE_URL="git@github.com:${USER}/${REPO_NAME}.git"
  fi
  # set remote if not present
  if ! git remote | grep -q origin; then
    git remote add origin "$REMOTE_URL"
  fi
  git branch -M "$BRANCH"
  git push -u origin "$BRANCH" --force
  echo "Pushed to GitHub: $REMOTE_URL"
else
  echo "gh CLI not found. Repo initialized locally. To push to GitHub, create a remote and run:'"
  echo "  git remote add origin git@github.com:<owner>/${REPO_NAME}.git"
  echo "  git push -u origin ${BRANCH}"
fi

echo "Done."
