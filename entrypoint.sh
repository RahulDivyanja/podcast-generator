#!/bin/sh
set -e

echo "===================================="
echo "Creating an entry point"
echo "===================================="

git config --global user.name "${GITHUB_ACTOR:-github-actions}"
git config --global user.email "${INPUT_EMAIL:-github-actions@github.com}"
git config --global --add safe.directory /github/workspace

python3 /usr/bin/feed.py

git add -A
git diff --cached --quiet || git commit -m "Update Feed"
git push --set-upstream origin main

echo "===================================="
