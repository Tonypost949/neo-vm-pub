#!/usr/bin/env bash
# Shared toolchain for every free VM box. Idempotent, silent, ~40 s.
set -uo pipefail

sudo apt-get update -qq

sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
  build-essential curl wget git jq unzip zip p7zip-full \
  ffmpeg imagemagick tesseract-ocr tesseract-ocr-eng poppler-utils \
  ripgrep fd-find htop tmux screen ncdu tree \
  sqlite3 postgresql-client redis-tools \
  net-tools dnsutils whois nmap sshpass rsync \
  python3-venv python3-pip python3-dev pipx \
  chromium-browser 2>/dev/null || \
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq chromium 2>/dev/null || true

python3 -m pip install --quiet --break-system-packages \
  requests beautifulsoup4 lxml pandas numpy openpyxl xlsxwriter \
  python-docx docx2pdf pypdf pdfplumber pytesseract pillow \
  playwright 2>/dev/null || true

python3 -m playwright install --with-deps chromium >/dev/null 2>&1 || true

echo "toolchain ready: $(python3 --version), node $(node --version 2>/dev/null || echo n/a), ffmpeg $(ffmpeg -version 2>/dev/null | head -1 | cut -d' ' -f3 || echo n/a)"
