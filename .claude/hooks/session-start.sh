#!/usr/bin/env bash
# SessionStart hook: fetch, then say when the checkout is stale, before the
# session reads any doc. Its stdout reaches the agent's context. AGENTS.md, Git.
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

if ! git fetch --prune -q 2>/dev/null; then
  echo "Session start: git fetch failed, so the docs here may be stale. Run git fetch --prune before reading them."
  exit 0
fi

branch=$(git branch --show-current)
[ -n "$branch" ] || exit 0

if [ -n "$(git config "branch.$branch.merge")" ] && ! git rev-parse --verify -q '@{u}' >/dev/null; then
  echo "Session start: the upstream of $branch is gone (its PR was merged). Switch to an up-to-date origin/main before reading any doc, and create the new branch once your session role is known, as AGENTS.md (Git) says."
  exit 0
fi

behind=$(git rev-list --count HEAD..origin/main 2>/dev/null)
if [ "${behind:-0}" -gt 0 ]; then
  echo "Session start: $branch is $behind commit(s) behind origin/main, so its docs may be stale. Read docs from origin/main, or bring the branch up to date first."
fi
exit 0
