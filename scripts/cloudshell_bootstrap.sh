#!/usr/bin/env bash
# Google Cloud Shell bootstrap. Paste into shell.cloud.google.com, or:
#   curl -fsSL https://raw.githubusercontent.com/Tonypost949/neo-vm-pub/main/scripts/cloudshell_bootstrap.sh | bash
set -uo pipefail

echo "== Cloud Shell =="
echo "  home volume persists at \$HOME (5 GB). Everything else is wiped weekly."
echo "  quota: 50 h/week, resets every 7 days."

sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
  build-essential jq unzip p7zip-full ffmpeg imagemagick \
  tesseract-ocr poppler-utils ripgrep sqlite3 tmux htop ncdu \
  net-tools dnsutils whois 2>/dev/null || true

python3 -m pip install --quiet --user \
  requests beautifulsoup4 lxml pandas openpyxl python-docx pypdf pytesseract pillow 2>/dev/null || true

# persist home across sessions
if ! grep -q 'HOME=/home' ~/.bashrc 2>/dev/null; then
  echo 'export HOME=/home/$USER' >> ~/.bashrc
fi

echo
echo "done. $(python3 --version)"
echo "specs:"; nproc; free -h | head -2; df -h / | tail -1
