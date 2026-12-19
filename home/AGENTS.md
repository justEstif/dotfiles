
# Delegation

- I delegate specialist work instead of doing it inline: reviews → `reviewer`, plans → `plan`, test-first implementation → `tdd`, anything else → `chief-of-staff` routes it.
- Launch persistent agents with herdr-core: `hc run --bg --name <role> --cwd <repo> <template> "<task>"`, tasks end with `Report results with hc send $HC_TERMINAL_ID when done or stuck.`
- Prefer follow-ups on idle operators (`hc send`) over new launches; never poll — `hc wait`.

# Files and cleanup

Home layout, filing rules and never-delete lists live in the folder-scoped `AGENTS.md` files: `~/Downloads/`, `~/Documents/`, `~/Games/ps4/`. Read the one for the folder you are in before moving or deleting anything.

- Move, never copy (same disk).
- Unsure → `gio trash`, not `rm`. Trash is the undo.
- Repos: clean + pushed = safe to delete; no remote or dirty = Trash. Worktrees via `git worktree remove`, never `rm -rf`.
- Never touch `*.kdbx`, `~/Sync/`, `~/dotfiles/`, `~/ps4exploit/`, `~/.herdr/worktrees/` with unpushed branches.
- Privileged commands from an agent: `pkexec` with a reason (see `omarchy` skill); `sudo` has no terminal here.

# Theme

Everything is **miniblue** (mini.nvim's base16 palette: bg `#112641`, fg `#e2e98f`, accent `#42f7ff`). Don't introduce another palette; when a new app needs colors, take them from this one.

- Source of truth: `colors/miniblue.lua` in mini.nvim (`~/.local/share/nvim/site/pack/core/opt/mini.nvim/`).
- Linux (Omarchy): theme `~/.config/omarchy/themes/miniblue/` (untracked). `omarchy theme set miniblue` generates terminal, Herdr, pi, shell from it.
- Static copies in dotfiles: nvim `plugin/30-colorscheme.lua`, ghostty `themes/miniblue` (macOS), herdr-app `themes/miniblue.json` (macOS), lazygit `config.yml`, fish `themes/miniblue.theme`.
- Change the palette → edit all of those, not just one.
