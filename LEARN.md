# Setup Notes

## Environment
- OS: Debian GNU/Linux 13 (trixie)
- Architecture: aarch64 (ARM64, Raspberry Pi 5)

## Installed Tools

### GitHub CLI
- Installed via official apt repository
- Version: 2.95.0
- Auth: `gh auth login`

### Node.js & npm
- Installed via apt (`nodejs npm`)
- Node version: v20.19.2
- npm version: 9.2.0

### Netlify CLI
- Installed via npm globally (`sudo npm install -g netlify-cli`)
- Version: 26.1.0
- Auth: `netlify login`

## Desktop Widget (Conky)
- Installed: `conky-all` via apt
- Config: `~/.config/conky/conky.conf`
- Shows: CPU (per-core + temp), RAM, disk, network, top processes
- Auto-starts via `~/.config/autostart/conky.desktop`
- Start manually: `conky --daemonize`
- Stop: `pkill conky`
- **Wayland/labwc note:** the compositor centers normal windows. Fixed by
  `own_window_type = 'override'` + `out_to_wayland = false` (forces XWayland),
  which lets `alignment = 'top_right'` work. Size is 1.5x (font 14, width 340).

## DNS
- Set to Google DNS: `8.8.8.8`, `8.8.4.4`
- Managed via NetworkManager (`nmcli`)
- Ignores router-pushed DNS (`ipv4.ignore-auto-dns yes`)

## Setup Scripts
- `./setup.sh`        — installs GitHub CLI, Node.js + npm, Netlify CLI
- `./setup-conky.sh`  — installs + configures the Conky widget, sets autostart, starts it
- `./setup-dns.sh`    — sets Google DNS on the active NetworkManager connection
