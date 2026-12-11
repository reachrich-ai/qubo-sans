#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./publish.sh <github-username> [repo-name] [public|private]
# Example:
#   ./publish.sh lune qubo-sans public

GITHUB_USER="${1:-}"
REPO_NAME="${2:-qubo-sans}"
VISIBILITY="${3:-public}"
VERSION_TAG="v3.1.0"

if [ -z "$GITHUB_USER" ]; then
  echo "Usage: ./publish.sh <github-username> [repo-name] [public|private]"
  echo "Example: ./publish.sh yourname qubo-sans public"
  exit 1
fi

echo "==> Initializing Git repository for ${GITHUB_USER}/${REPO_NAME}..."
if [ ! -d ".git" ]; then
  git init -b main
fi

git add .
if ! git diff --cached --quiet; then
  git commit -m "feat: release Qubo Sans ${VERSION_TAG} (Regular 550 + Bold 700, TTF & WOFF2)"
fi

git tag -f "${VERSION_TAG}"

if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  echo "==> GitHub CLI detected. Creating/pushing repo and publishing ${VERSION_TAG} release..."
  if ! gh repo view "${GITHUB_USER}/${REPO_NAME}" >/dev/null 2>&1; then
    gh repo create "${GITHUB_USER}/${REPO_NAME}" --"${VISIBILITY}" --source=. --remote=origin --push
  else
    git remote set-url origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git" 2>/dev/null ||       git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
    git push -u origin main
  fi
  git push -f origin "${VERSION_TAG}"
  gh release create "${VERSION_TAG}"     fonts/ttf/QuboSans-Regular.ttf     fonts/ttf/QuboSans-Bold.ttf     fonts/woff2/QuboSans-Regular.woff2     fonts/woff2/QuboSans-Bold.woff2     --title "Qubo Sans ${VERSION_TAG}"     --notes "Unified Qubo Sans V3.1 (Regular 550 + Bold 700): optical-safe open letters, solid tabular digits 0-9, 99 kerning pairs, and 97 glyphs in TTF & WOFF2."     || echo "Note: Release ${VERSION_TAG} may already exist."
else
  echo "==> GitHub CLI (gh) not authenticated. Pushing via standard git remote..."
  echo "    Make sure you have already created an empty repo at https://github.com/${GITHUB_USER}/${REPO_NAME}"
  git remote set-url origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git" 2>/dev/null ||     git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
  git push -u origin main
  git push -f origin "${VERSION_TAG}"
fi

echo "==> Done! Visit: https://github.com/${GITHUB_USER}/${REPO_NAME}"
