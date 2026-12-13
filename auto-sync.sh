#!/bin/bash
cd "$(dirname "$0")"
while true; do
  git add -A
  git diff --cached --quiet || git commit -qm "Auto-sync: $(date '+%Y-%m-%d %H:%M:%S')"
  git pull -q --rebase --autostash || git rebase --abort
  git push -q
  sleep 30
done
