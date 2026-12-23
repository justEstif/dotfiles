# herdr-core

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

Everything is **Catppuccin Mocha** (bg `#1e1e2e`, fg `#cdd6f4`, accent `#89b4fa`). Don't introduce another palette; when a new app needs colors, take them from this one.

- Prefer the official theme/package for each app (stock Omarchy theme, ghostty's bundled theme, the `catppuccin/nvim` plugin, fish's bundled theme) over a hand-written copy. Write our own file only when nothing official exists.
- Palette reference: https://catppuccin.com/palette — Linux state: `~/.local/state/omarchy/current/theme/`.
- Linux (Omarchy): `omarchy theme set catppuccin` generates terminal, Herdr, pi, shell from it.
- Static config in dotfiles: nvim `plugin/30-colorscheme.lua` (catppuccin/nvim), ghostty `macos.conf` (`theme = catppuccin-mocha`, bundled), herdr-app `themes/catppuccin-mocha.json` (macOS; Herdr ships no Catppuccin, so a copy of `haksolot/catppuccin-herdr`, MIT), lazygit `config.yml` (official Catppuccin config), fish `conf.d/theme.fish` (bundled theme).
- Change the palette → edit all of those, not just one.
