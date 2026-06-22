#!/usr/bin/env bash
set -euo pipefail

echo "=== Conky Desktop Widget Setup ==="

# --- Install ---
if ! command -v conky &>/dev/null; then
  echo "[+] Installing Conky..."
  sudo apt install -y conky-all
else
  echo "[✓] Conky already installed: $(conky --version 2>&1 | head -1)"
fi

# --- Config ---
echo "[+] Writing ~/.config/conky/conky.conf ..."
mkdir -p ~/.config/conky
cat > ~/.config/conky/conky.conf << 'CONKYEOF'
conky.config = {
    -- Window
    alignment = 'top_right',
    gap_x = 30,
    gap_y = 60,
    minimum_width = 340,
    maximum_width = 340,

    -- Force X11 (fixes positioning on Wayland/labwc)
    out_to_wayland = false,
    out_to_x = true,

    -- Appearance
    background = true,
    own_window = true,
    own_window_type = 'override',
    own_window_argb_visual = true,
    own_window_argb_value = 180,
    own_window_colour = '000000',
    own_window_hints = 'undecorated,below,sticky,skip_taskbar,skip_pager',

    -- Font (1.5x)
    font = 'DejaVu Sans Mono:size=14',
    default_color = 'white',
    color1 = '00BFFF',  -- headers (cyan)
    color2 = '90EE90',  -- ok (green)
    color3 = 'FF6347',  -- warn (red)

    -- Behaviour
    update_interval = 2,
    double_buffer = true,
    no_buffers = true,
    use_xft = true,
    draw_shades = false,
    draw_borders = false,
    border_width = 0,
    stippled_borders = 0,
}

conky.text = [[
${color1}SYSTEM${color}  ${hr 1}
Host:  ${nodename}
Uptime:  ${uptime_short}
Kernel:  ${kernel}

${color1}CPU${color}  ${hr 1}
${cpu cpu0}%  ${cpubar cpu0 12,330}
Core 1: ${cpu cpu1}%  Core 2: ${cpu cpu2}%
Core 3: ${cpu cpu3}%  Core 4: ${cpu cpu4}%
Freq:  ${freq_g}GHz
Temp:  ${execi 5 vcgencmd measure_temp | cut -d= -f2}

${color1}MEMORY${color}  ${hr 1}
RAM:  ${mem} / ${memmax}
${membar 12,330}
Swap: ${swap} / ${swapmax}

${color1}DISK${color}  ${hr 1}
/:  ${fs_used /} / ${fs_size /}
${fs_bar 12,330 /}

${color1}NETWORK${color}  ${hr 1}
${if_up wlan0}WiFi:  ${addr wlan0}
 Up:  ${upspeed wlan0}   Down: ${downspeed wlan0}${endif}
${if_up eth0}Eth:   ${addr eth0}
 Up:  ${upspeed eth0}   Down: ${downspeed eth0}${endif}

${color1}TOP PROCESSES${color}  ${hr 1}
${color1}Name             CPU%   MEM%${color}
${top name 1}  ${top cpu 1}  ${top mem 1}
${top name 2}  ${top cpu 2}  ${top mem 2}
${top name 3}  ${top cpu 3}  ${top mem 3}
${top name 4}  ${top cpu 4}  ${top mem 4}
${top name 5}  ${top cpu 5}  ${top mem 5}
]]
CONKYEOF

# --- Autostart ---
echo "[+] Setting up autostart..."
mkdir -p ~/.config/autostart
cat > ~/.config/autostart/conky.desktop << 'DESKTOP'
[Desktop Entry]
Type=Application
Name=Conky
Exec=conky --daemonize
Hidden=false
NoDisplay=false
X-GNOME-Autostart-enabled=true
DESKTOP

# --- (Re)start ---
echo "[+] Starting Conky..."
pkill conky 2>/dev/null || true
sleep 1
DISPLAY=:0 conky --daemonize >/dev/null 2>&1 &
sleep 2

echo ""
echo "=== Conky running (top-right corner) ==="
echo "Edit:    ~/.config/conky/conky.conf"
echo "Restart: pkill conky && conky --daemonize"
