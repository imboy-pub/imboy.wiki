#!/usr/bin/env bash
# 将 wiki 同步推送到 GitHub、GitCode、Gitee 三个平台
set -euo pipefail

LOCAL_BRANCH="${1:-main}"
REMOTE_BRANCH="master"   # GitHub/Gitee/GitCode wiki 默认读取 master

echo "Pushing wiki ($LOCAL_BRANCH -> $REMOTE_BRANCH) to all platforms..."

FAILED=()

push_remote() {
  local remote="$1"
  if git push "$remote" "$LOCAL_BRANCH:$REMOTE_BRANCH" -f; then
    echo "✓ $remote"
  else
    echo "✗ $remote FAILED"
    FAILED+=("$remote")
  fi
}

push_remote github
push_remote gitcode
push_remote gitee

if [ ${#FAILED[@]} -gt 0 ]; then
  echo ""
  echo "Failed remotes: ${FAILED[*]}"
  echo "Tip: wiki repos must be initialized on the web UI before first push."
  exit 1
fi

echo "All platforms synced."
