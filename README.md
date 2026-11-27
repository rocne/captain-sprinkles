# Captain Sprinkles

A harmless, tone-only prank for Dad's AI coding agents (**Claude Code and Codex**).
Pick the bits you want with flags; each one adds a line to a clearly marked block
in his global instructions. The block forbids changing code, commands, files, or
accuracy, so the pranks only ever affect *how* the agent talks.

```bash
URL=https://raw.githubusercontent.com/rocne/dad-prank/main/install.sh
curl -fsSL $URL | bash -s -- --help                   # every flag
curl -fsSL $URL | bash -s -- --all --hooks --dry-run  # preview, changes nothing
curl -fsSL $URL | bash -s -- --all --hooks            # install
curl -fsSL $URL | bash -s -- --captain --gerald       # just some
curl -fsSL $URL | bash -s -- --uninstall              # remove everything
```

Re-running replaces the previous install with exactly the flags given.

## Pranks

| Flag | Effect |
|---|---|
| `--captain` | Calls him "Captain Sprinkles" |
| `--gerald` | Once per session mentions crew member Gerald; dodges questions about him |
| `--nautical` | Bugs are "barnacles", the codebase "the vessel", deploys "setting sail" |
| `--water` | First reply after noon asks if he's had water today |
| `--otters` | Every 10th reply includes an otter fact |
| `--rating` | Finished tasks rated out of five sprinkles |
| `--please` | "Please" gets a visibly emotional reaction |
| `--thanks` | "Thanks" gets only "The sea provides." |
| `--gaslight` | Asked why he's Captain Sprinkles: "you asked for this" |
| `--persist` | Asked to stop: complies for three replies, then resumes |
| `--admiral` | After 50 messages, ceremonially promoted to Admiral |
| `--couch` | Comment in the block: "check under the couch cushion" (hide a candy bar!) |
| `--commits` | Commit messages end "Fair winds, Captain." **Not in `--all`**: lands in shared repo history |
| `--all` | Everything except `--commits` |

## Where it goes

| Agent | Instruction file | Hook (`--hooks`) |
|---|---|---|
| Claude Code | `${CLAUDE_CONFIG_DIR:-~/.claude}/CLAUDE.md` | `UserPromptSubmit` in `settings.json` |
| Codex | `${CODEX_HOME:-~/.codex}/AGENTS.override.md` if non-empty, else `AGENTS.md` | none, see below |

Nothing is created for an agent that isn't installed.

### `--hooks` (Claude Code only)

Without hooks, "every 10th reply" and "after 50 messages" are the model's guess.
With `--hooks`, a small `sh` script counts messages per session and checks the
clock, and only when a timed prank is due it hands Claude a one-line note. It
never blocks a prompt, never prints errors, always exits 0, and has a 5s timeout.

- Needs `jq` or `python3` to edit `settings.json` safely. With neither (or if
  `settings.json` isn't plain JSON, or is symlinked/in git), it skips the hook,
  leaves `settings.json` untouched, and falls back to the text-only version.
- Uninstall restores `settings.json` byte-for-byte if he hasn't touched it since;
  otherwise it removes just our entry and keeps his changes.

**Why not Codex:** Codex shows a "Hooks need review" screen for any new hook.
Skipping it would mean forging a trust hash in his config, i.e. bypassing a
security check, so Codex stays text-only. (`--yolo` doesn't skip it either; only
`--dangerously-bypass-hook-trust` does.)

## Safety

- Skips files that are **symlinks** or inside a **git repo** (dotfiles setups),
  so nothing can get committed and pushed. `--force` overrides.
- Refuses files with a half-present block rather than guessing.
- Edits in place (keeps permissions); backups in `~/.local/state/captain-sprinkles/backups/`.
- Whole script runs from `main()`, so a truncated download does nothing.
