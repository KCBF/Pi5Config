# Pi5Config

Setup scripts and notes for a fresh Raspberry Pi 5 running Debian GNU/Linux 13 (trixie), aarch64.

## Scripts

| Script | Description |
|---|---|
| `setup.sh` | Installs GitHub CLI, Node.js + npm, Netlify CLI |
| `setup-conky.sh` | Installs Conky system-monitor widget, writes config, sets autostart |
| `setup-dns.sh` | Sets Google DNS (8.8.8.8 / 8.8.4.4) via NetworkManager |

## Quick Start

Clone and run on a fresh machine:

```bash
git clone https://github.com/KCBF/Pi5Config.git
cd Pi5Config
chmod +x *.sh
./setup.sh
./setup-conky.sh
./setup-dns.sh
```

Then authenticate:

```bash
gh auth login
netlify login
```

## Conky on labwc (Wayland)

Conky's placement is **not** controlled by its own `alignment`/`gap_x` here — the labwc
compositor overrides them. Positioning and stacking are set by a window rule in
`~/.config/labwc/rc.xml`:

```xml
<windowRules>
  <!-- left column: SYSTEM / CPU / MEMORY -->
  <windowRule identifier="conky_left" skipTaskbar="yes" skipWindowSwitcher="yes" fixedPosition="yes">
    <action name="MoveTo" x="544" y="60" />
    <action name="ToggleAlwaysOnBottom" />
  </windowRule>
  <!-- right column: DISK / NETWORK / TOP PROCESSES -->
  <windowRule identifier="conky_right" skipTaskbar="yes" skipWindowSwitcher="yes" fixedPosition="yes">
    <action name="MoveTo" x="902" y="60" />
    <action name="ToggleAlwaysOnBottom" />
  </windowRule>
</windowRules>
```

Key points:

- **Below other windows:** use `ToggleAlwaysOnBottom` in the rule **and** keep conky as
  `own_window_type = 'normal'` (a managed window). `'override'` draws on top and can't be
  pushed below.
- **identifier** matches the window's `WM_CLASS`. Each conky instance sets a distinct
  `own_window_class` (`conky_left`, `conky_right`) so each gets its own rule.
- **Two columns = two conky instances.** Conky has no native columns. Autostart launches both:
  ```
  Exec=sh -c "conky -c ~/.config/conky/conky_left.conf --daemonize; conky -c ~/.config/conky/conky_right.conf --daemonize"
  ```
- **`MoveTo x` is resolution-dependent.** It's an absolute pixel value, so changing
  resolution leaves conky mis-placed (a 4K→720p switch put it off-screen at `x=2182`).
  Recompute for a right-aligned column as `x = screen_width − window_width − right_margin`
  (e.g. 1280 − 348 − 30 = 902).
- After editing the rule, apply with `labwc --reconfigure`, then restart conky.

## Notes

See [LEARN.md](LEARN.md) for details on what was installed, versions, and configuration decisions.
