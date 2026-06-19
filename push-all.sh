#!/usr/bin/env bash
# 将 wiki 同步推送到 GitHub、GitCode、Gitee 三个平台
set -euo pipefail

BRANCH="${1:-main}"

echo "Pushing wiki to all platforms (branch: $BRANCH)..."

git push github "$BRANCH" && echo "✓ GitHub"
git push gitcode "$BRANCH" && echo "✓ GitCode"
git push gitee "$BRANCH" && echo "✓ Gitee"

echo "All platforms synced."
