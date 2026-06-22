#!/usr/bin/env bash
set -euo pipefail

echo "=== Dev Environment Setup ==="
echo "OS: $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '\"')"
echo "Arch: $(uname -m)"
echo ""

# --- GitHub CLI ---
if ! command -v gh &>/dev/null; then
  echo "[+] Installing GitHub CLI..."
  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
    | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
  sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
    | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
  sudo apt update -q
  sudo apt install -y gh
  echo "    gh $(gh --version | head -1)"
else
  echo "[✓] GitHub CLI already installed: $(gh --version | head -1)"
fi

# --- Node.js & npm ---
if ! command -v node &>/dev/null; then
  echo "[+] Installing Node.js and npm..."
  sudo apt install -y nodejs npm
  echo "    node $(node --version), npm $(npm --version)"
else
  echo "[✓] Node.js already installed: $(node --version), npm $(npm --version)"
fi

# --- Netlify CLI ---
if ! command -v netlify &>/dev/null; then
  echo "[+] Installing Netlify CLI..."
  sudo npm install -g netlify-cli
  echo "    $(netlify --version)"
else
  echo "[✓] Netlify CLI already installed: $(netlify --version)"
fi

echo ""
echo "=== Done! ==="
echo ""
echo "Other scripts:"
echo "  ./setup-conky.sh    # desktop system-monitor widget"
echo "  ./setup-dns.sh      # set Google DNS"
echo ""
echo "Next steps:"
echo "  gh auth login       # authenticate GitHub CLI"
echo "  netlify login       # authenticate Netlify CLI"
