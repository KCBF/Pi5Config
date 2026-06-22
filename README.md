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

## Notes

See [LEARN.md](LEARN.md) for details on what was installed, versions, and configuration decisions.
