#!/usr/bin/env bash
set -euo pipefail

echo "=== Google DNS Setup (via NetworkManager) ==="

ACTIVE_CON=$(nmcli -t -f NAME,DEVICE connection show --active | grep -v loopback | head -1 | cut -d: -f1)

if [ -z "$ACTIVE_CON" ]; then
  echo "[!] No active connection found — aborting."
  exit 1
fi

CURRENT_DNS=$(nmcli connection show "$ACTIVE_CON" | grep ipv4.dns: | awk '{print $2}')
if echo "$CURRENT_DNS" | grep -q "8.8.8.8"; then
  echo "[✓] Google DNS already set on \"$ACTIVE_CON\""
else
  echo "[+] Setting Google DNS (8.8.8.8, 8.8.4.4) on \"$ACTIVE_CON\"..."
  sudo nmcli connection modify "$ACTIVE_CON" ipv4.dns "8.8.8.8 8.8.4.4" ipv4.ignore-auto-dns yes
  sudo nmcli connection up "$ACTIVE_CON" > /dev/null
fi

echo ""
echo "Current resolv.conf:"
grep nameserver /etc/resolv.conf
