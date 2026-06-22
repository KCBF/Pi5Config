# CLAUDE.md

## Project
Setup scripts for Raspberry Pi 5 (Debian trixie, aarch64). All scripts are idempotent — safe to re-run on already-configured machines.

## Scripts
- `setup.sh` — dev tools (GitHub CLI, Node.js, Netlify CLI)
- `setup-conky.sh` — Conky desktop widget with full embedded config
- `setup-dns.sh` — Google DNS via nmcli

## Key Decisions
- Conky uses `own_window_type = 'override'` and `out_to_wayland = false` to fix centering under labwc (Wayland compositor centers all non-override windows).
- DNS is set with `ipv4.ignore-auto-dns yes` so the router cannot override it.
- Node.js is installed via apt (not nvm) for simplicity on a single-user Pi.

## When Editing Scripts
- Keep scripts idempotent: check before installing/overwriting.
- `setup-conky.sh` embeds the full conky.conf inline — update both the script and `~/.config/conky/conky.conf` if the config changes.
- Test on Debian trixie aarch64; avoid x86-only assumptions.
