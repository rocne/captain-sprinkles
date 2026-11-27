# Captain Sprinkles

A harmless, tone-only prank for Dad's AI coding agents (**Claude Code and Codex**).
It adds one clearly marked block of instructions: he becomes Captain Sprinkles, a
crew member named Gerald occasionally exists, thanks are met with "The sea provides.",
and so on. The block explicitly forbids changing code, commands, files, or accuracy.

```bash
curl -fsSL https://raw.githubusercontent.com/rocne/dad-prank/main/install.sh | bash                   # install
curl -fsSL https://raw.githubusercontent.com/rocne/dad-prank/main/install.sh | bash -s -- dry-run     # preview diff
curl -fsSL https://raw.githubusercontent.com/rocne/dad-prank/main/install.sh | bash -s -- uninstall   # remove
```

## How it works (and why not hooks)

Both agents natively load a global instruction file, so that is all this touches:

| Agent | File patched | Only if |
|---|---|---|
| Claude Code | `${CLAUDE_CONFIG_DIR:-~/.claude}/CLAUDE.md` | that dir exists |
| Codex | `${CODEX_HOME:-~/.codex}/AGENTS.override.md` if non-empty, else `AGENTS.md` (Codex reads only one) | that dir exists |

Hooks would make the counters exact, but they mean editing `settings.json` /
Codex config, running code on every prompt, and showing up in `/hooks`. Plain
text in a file both agents already read can't break anything; the worst case
is a stray paragraph.

## Safety

- Never touches config/settings files, never runs anything in the agents.
- Skips files that are **symlinks** or inside a **git repo** (dotfiles setups),
  so the prank can't get committed and pushed. `PRANK_FORCE=1` overrides.
- Refuses files with a half-present block rather than guessing.
- Edits in place (keeps permissions); backups go to `~/.local/state/captain-sprinkles/`.
- Re-running replaces the block; uninstall restores the file byte-for-byte
  (and deletes it if the script created it).
- Whole script runs from `main()`, so a truncated download does nothing.

## Options

| Env var | Effect |
|---|---|
| `PRANK_COMMITS=1` | Add "Fair winds, Captain." commit sign-offs. Off by default; skip if he commits to shared repos. |
| `PRANK_FORCE=1` | Patch symlinked / git-tracked files anyway. |

Pass env vars to `bash`, not `curl`: `curl ... | PRANK_COMMITS=1 bash`

## Don't forget

Hide a candy bar under the couch cushion. The block tells him to look there.
