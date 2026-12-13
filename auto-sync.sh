#!/bin/bash
cd "$(dirname "$0")"
G="/c/Program Files/Git/cmd/git.exe"
while true; do
  "$G" add -A
  "$G" diff --cached --quiet || "$G" commit -qm "Auto-sync: $(date '+%Y-%m-%d %H:%M:%S')"
  "$G" pull -q --rebase --autostash
  "$G" push -q
  sleep 30
done
