#!/usr/bin/env bash
# 将 wiki 同步推送到 GitHub、GitCode、Gitee 三个平台
set -euo pipefail
cd "$(dirname "$0")"       # 脚本与远端交互必须在本仓内执行，不依赖调用方 cwd

LOCAL_BRANCH="${1:-main}"   # 目标分支按平台不同：GitHub/Gitee=master、GitCode=main（见下方 push_remote 调用）

echo "Pushing wiki ($LOCAL_BRANCH -> $REMOTE_BRANCH) to all platforms..."

FAILED=()

push_remote() {
  local remote="$1"
  local target="$2"
  if git push "$remote" "$LOCAL_BRANCH:$target" -f; then
    echo "✓ $remote ($target)"
  else
    echo "✗ $remote FAILED"
    FAILED+=("$remote")
  fi
}

push_remote github master    # GitHub wiki 读 master
push_remote gitcode main     # GitCode wiki HEAD 指向 main
push_remote origin master    # Gitee wiki 读 master（远端名 origin，非 gitee）

if [ ${#FAILED[@]} -gt 0 ]; then
  echo ""
  echo "Failed remotes: ${FAILED[*]}"
  echo "Tip: wiki repos must be initialized on the web UI before first push."
  exit 1
fi

echo "All platforms synced."
