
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
