# Captain Sprinkles

A harmless prank for Dad's AI coding setup. Adds one clearly marked block to his
global `CLAUDE.md` / `AGENTS.md` that changes the assistant's *tone only*:
he becomes Captain Sprinkles, a crew member named Gerald occasionally exists,
thanks are met with "The sea provides.", and so on.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/rocne/dad-prank/main/install.sh | bash
```

Auto-detects `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, `~/AGENTS.md`,
`~/.config/AGENTS.md` (patches whichever exist). Re-running replaces the block
rather than duplicating it. Each file is backed up as `<file>.bak.<timestamp>`.

| Env var | Effect |
|---|---|
| `PRANK_FILES="path1 path2"` | Patch exactly these files |
| `PRANK_COMMITS=1` | Also add "Fair winds, Captain." commit sign-offs. Off by default: skip it if he commits to shared repos. |

```bash
curl -fsSL https://raw.githubusercontent.com/rocne/dad-prank/main/install.sh | PRANK_COMMITS=1 bash
```

## Uninstall

```bash
curl -fsSL https://raw.githubusercontent.com/rocne/dad-prank/main/uninstall.sh | bash
```

Or just delete everything between the `BEGIN/END CAPTAIN SPRINKLES` markers.

## Don't forget

Hide a candy bar under the couch cushion. The block tells him to look there.
