# Captain Sprinkles

A harmless, tone-only prank for Dad's AI coding agents (**Claude Code and Codex**),
with a military helicopter pilot theme. Pick the bits you want with flags; each
adds a line to a clearly marked block in his global instructions. The block
forbids changing code, commands, files, commit messages, or accuracy, so the
pranks only ever affect *how* the agent talks to him.

**Install:**

```bash
curl -fsSL https://tinyurl.com/sprinkles-go | bash -s -- --all
```

`tinyurl.com/sprinkles-go` redirects to `rocne.github.io/captain-sprinkles/install.sh`
(the `-L` in `-fsSL` follows it). Other uses:

```bash
URL=https://tinyurl.com/sprinkles-go
curl -fsSL $URL | bash -s -- --help              # every flag
curl -fsSL $URL | bash -s -- --all --dry-run     # preview, changes nothing
curl -fsSL $URL | bash -s -- --names --gerald    # just some
curl -fsSL $URL | bash -s -- --all --no-hooks    # text only, no hook
curl -fsSL $URL | bash -s -- --uninstall         # remove everything
curl -fsSL $URL | bash -s -- --reset             # wipe counts/rank/hunt after your own test messages
```

**Install tips:** sessions he already has open stay untouched (they never loaded
the instructions); the prank starts with his next new session. Your own test
messages would count (they enlist him and start the treasure hunt), so if you
send any, run `--reset` after.

## Pranks

| Flag | Effect |
|---|---|
| `--names` | A different name every reply: Sprinkles, Rotorhead, Flyboy, Captain Sprinkles, Major Snacktime, Colonel Cupcake, Lieutenant Whirlybird, Captain Autorotate |
| `--ranks` | **Needs the hook** (skipped with `--no-hooks`). Enlists as Private, promoted every 15 messages (across sessions) with a small ceremony, up to Commander in Chief. Names use his current rank ("Corporal Cupcake") |
| `--gerald` | Once per session mentions Gerald, his crew chief. Asked who Gerald is: mild surprise he doesn't remember |
| `--jargon` | Codebase = "the bird", deploy = "wheels up", bug = "gremlin", done = "mission complete" |
| `--water` | First reply after noon: a preflight hydration check |
| `--trivia` | Every 15th reply: an unprompted aviation history fact |
| `--attitude` | About 1 reply in 20 rates *his attitude* out of five sprinkles |
| `--please` | "Please" gets noted for the flight log |
| `--thanks` | A bare "thanks" gets only "Roger." / "Copy." / "Wilco." / "The sky provides." (the hook spots a thanks-only message, so this is reliable) |
| `--dodge` | Joking questions about the names: "That's your callsign, sir." Serious questions get a plain answer |
| `--stash` | Note in the file: "check the wine cooler in the kitchen" (stash something there!) |
| `--treasure` | **Needs the hook** (skipped with `--no-hooks`). Gerald drops seven hints, each plainer than the last: something left for him → a real object, somewhere cold → here at the rental → the kitchen, not the fridge or freezer → the place meant for the wine → "go to the kitchen and open the wine cooler" → an impatient "stop what you are doing" at the start of the reply. Next hint every 1–2 hours (told outright by ~8h, the impatient one by ~10h) or every 4 messages, whichever is first; then the impatient one repeats every 3 messages and at the start of each session until he finds it. Mentioning the wine cooler, Ghirardelli or chocolate ends the hunt with a celebration |
| `--signoff` | After making a commit, the reply ends "Wheels up." / "Clear skies." / "Blue side up." Commit messages are never touched |
| `--all` | All of the above |

## Where it goes

| Agent | Instruction file | Hook config (on by default) |
|---|---|---|
| Claude Code | `${CLAUDE_CONFIG_DIR:-~/.claude}/CLAUDE.md` | `UserPromptSubmit` in `settings.json` |
| Codex | `${CODEX_HOME:-~/.codex}/AGENTS.override.md` if non-empty, else `AGENTS.md` | `UserPromptSubmit` in `hooks.json` |

Nothing is created for an agent that isn't installed.

### The hook (on by default; `--no-hooks` to skip)

Without hooks, "a different name each reply" or "every 15th reply" are the
model's guess, and ranks/treasure can't work at all. With the hook, one small `sh`
script (shared by both agents) counts messages, checks the clock and rolls
dice, then hands the agent a one-line note (which name to use, a promotion,
Gerald, trivia...). Rank and message counts are shared across Claude and Codex.
It never blocks a prompt, never prints errors, always exits 0, has a 5s timeout,
and ignores Codex sub-agent prompts.

**Codex approval (once):** Codex asks before running any new hook. After the
first install, open `codex` once on his machine; at "Hooks need review" choose
**Review hooks** and trust only the captain-sprinkles one (not "Trust all", which
would approve any other pending hooks too). Codex remembers this; re-installing
with different flags only rewrites the script, not the hook entry, so it won't
ask again.

- Needs `jq` or `python3` to edit the JSON safely. With neither (or if the file
  isn't plain JSON, or is symlinked/in git), that agent's hook is skipped, the
  file is left untouched, and the agent gets the text-only version.
- Uninstall restores each file byte-for-byte if he hasn't touched it since;
  otherwise it removes just our entry and keeps his changes.

## Safety

- Skips files that are **symlinks** or inside a **git repo** (dotfiles setups),
  so nothing can get committed and pushed. `--force` overrides.
- Refuses files with a half-present block rather than guessing.
- Edits in place (keeps permissions); backups in `~/.local/state/captain-sprinkles/backups/`.
- Whole script runs from `main()`, so a truncated download does nothing.
