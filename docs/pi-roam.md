# Pi Roam (web UI for Pi) — when it stops

Runs as a systemd **user** service. Installed with mise (`npm:@earendil-works/pi-roam` in
`mise/config.toml`), not the official installer from pi.dev/roam.

| What | Where |
| --- | --- |
| Unit | `~/.config/systemd/user/pi-roam.service` + `pi-roam.service.d/override.conf` (not in dotfiles) |
| Binary | `~/.local/share/mise/shims/pi-roam` |
| Data | `~/.local/share/pi/pis/default` |
| Config / plugins | `~/.config/pi/server/default`, `~/.config/pi/plugins` |
| Log | `~/.local/state/pi/pis/default/logs/server.log` |
| Port | `127.0.0.1:8799` |

## It stopped: fix in 1 minute

1. `systemctl --user start pi-roam.service`
2. `pi-roam status --pi default` — should say `running`
3. Open `http://127.0.0.1:8799`. For the owner sign-in link: `journalctl --user -u pi-roam.service -n 5 | grep sign-in`

If step 1 fails: `journalctl --user -u pi-roam.service -n 50 --no-pager` and read the last error.

## Why it kept stopping (Dec 26 2026)

`pi-roam restart` (from the CLI, the web UI, or an agent's shell) stops the old server with **exit
code 0** and starts the new one as a child process. Under systemd that child is killed with the
main process, and `Restart=on-failure` does nothing on exit 0 — so the Pi stayed down.

Fix: the drop-in `pi-roam.service.d/override.conf` sets `Restart=always` (3 s). systemd now brings
it back after any exit.

Consequence: **`pi-roam stop` and `pi-roam restart` no longer keep it down.** Use systemd:

- stop: `systemctl --user stop pi-roam.service`
- restart: `systemctl --user restart pi-roam.service`

## Upgrade

`mise up npm:@earendil-works/pi-roam` then `systemctl --user restart pi-roam.service`.
Needs Node >= 26.15.1 (pinned in `mise/config.linux.toml`). New npm releases are hidden from mise
for 24 h unless the entry keeps `minimum_release_age = "0s"`.

## Not starting at boot

`systemctl --user is-enabled pi-roam.service` must print `enabled`; else
`systemctl --user enable pi-roam.service`. Also needs lingering:
`loginctl show-user "$USER" -p Linger` → `yes`.

## Switching to the official installer later

`curl -fsSL https://pi.dev/roam/install.sh | sh` installs its own Node and build to
`~/.local/share/pi/install`, links `~/.local/bin/pi-roam`, and uses the same data and config
folders. It does **not** create a systemd unit. After installing: point the unit's `ExecStart` at
`%h/.local/bin/pi-roam server`, remove the mise entry, run `systemctl --user daemon-reload &&
systemctl --user restart pi-roam.service`.
