# CLAUDE.md

## Project
Setup scripts for Raspberry Pi 5 (Debian trixie, aarch64). All scripts are idempotent — safe to re-run on already-configured machines.

## Scripts
- `setup.sh` — dev tools (GitHub CLI, Node.js, Netlify CLI)
- `setup-conky.sh` — Conky desktop widget with full embedded config
- `setup-dns.sh` — Google DNS via nmcli

## Key Decisions
- Conky positioning under labwc is controlled by a **labwc window rule** (`~/.config/labwc/rc.xml`), not by conky's own `alignment`/`gap_x`. labwc forces managed (`own_window_type = 'normal'`) windows to a fixed spot via an explicit `MoveTo` action, ignoring conky's requested geometry.
- "Below other windows" is achieved with the rule's `<action name="ToggleAlwaysOnBottom" />`. This requires `own_window_type = 'normal'` (a managed window). `'override'` positions itself correctly but always draws *on top* and cannot be sent below — so `override` is the wrong choice when you want conky behind your apps.
- `out_to_wayland = false` + `out_to_x = true` forces conky through XWayland so labwc window rules can target it by `identifier` (matched against `WM_CLASS`).
- Multi-column layout = **multiple conky instances**, one per column, each with a distinct `own_window_class` and its own labwc rule. Conky has no native columns, and the `goto`/`voffset` trick is unreliable when sections change height (e.g. conditional `if_up` network lines).
- DNS is set with `ipv4.ignore-auto-dns yes` so the router cannot override it.
- Node.js is installed via apt (not nvm) for simplicity on a single-user Pi.

## Conky Position Is Resolution-Dependent
- The labwc rule's `MoveTo x` is an absolute pixel value, so it breaks on resolution change. After a 4K→720p switch the old `x="2182"` left conky off-screen (still running, just invisible).
- Compute x for a right-aligned column: `x = screen_width - window_width - right_margin`. At 1280px wide with a 348px window and 30px margin → `x = 902`.
- Current layout (1280x720): left column `conky_left` at `x=544` (SYSTEM/CPU/MEMORY), right column `conky_right` at `x=902` (DISK/NETWORK/TOP PROCESSES).

## When Editing Scripts
- Keep scripts idempotent: check before installing/overwriting.
- `setup-conky.sh` embeds the full conky.conf inline — update both the script and `~/.config/conky/*.conf` if the config changes. NOTE: the script still ships the old single-column `override` config; the live setup has moved to two `normal`-type instances + labwc rules (see above) and the script is pending an update.
- Test on Debian trixie aarch64; avoid x86-only assumptions.
