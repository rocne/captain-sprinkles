#!/usr/bin/env bash
# Removes the Captain Sprinkles block from every file the installer touches.
#   curl -fsSL https://raw.githubusercontent.com/rocne/dad-prank/main/uninstall.sh | bash
set -euo pipefail
BEGIN='<!-- BEGIN CAPTAIN SPRINKLES -->'
END='<!-- END CAPTAIN SPRINKLES -->'
if [ -n "${PRANK_FILES:-}" ]; then read -r -a files <<<"$PRANK_FILES"
else files=("$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md" "$HOME/AGENTS.md" "$HOME/.config/AGENTS.md"); fi
for f in "${files[@]}"; do
  [ -f "$f" ] && grep -qF "$BEGIN" "$f" || continue
  tmp=$(mktemp)
  awk -v b="$BEGIN" -v e="$END" '$0==b{skip=1} !skip{ if ($0=="") blank++; else { while (blank) { print ""; blank-- } print } } $0==e{skip=0}' "$f" >"$tmp"
  cat "$tmp" >"$f" && rm -f "$tmp"
  echo "removed from $f"
done
