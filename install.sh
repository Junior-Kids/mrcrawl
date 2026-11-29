#!/bin/bash

# Mr. Crawl Auto-Installer
# Supports: Kali Linux, Ubuntu, Debian, NetHunter Proot, WSL

CYAN='\033[0;36m'
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${CYAN}[*] Memulai instalasi Mr. Crawl...${NC}"

if [ "$EUID" -ne 0 ]; then
    SUDO="sudo"
else
    SUDO=""
fi

echo -e "${CYAN}[*] Menginstall system dependencies (gcc, python3-dev, dll)...${NC}"
$SUDO apt-get update -y
$SUDO apt-get install -y python3 python3-pip python3-venv gcc build-essential python3-dev \
    libnss3 libnspr4 libatk1.0-0 libatk-bridge2.0-0 libcups2 libdrm2 libxkbcommon0 \
    libxcomposite1 libxdamage1 libxfixes3 libxrandr2 libgbm1 libasound2

echo -e "${CYAN}[*] Menyiapkan Virtual Environment...${NC}"
if [ ! -d "venv" ]; then
    python3 -m venv venv
fi
source venv/bin/activate

echo -e "${CYAN}[*] Menginstall Python packages...${NC}"
pip install --upgrade pip
pip install curl_cffi playwright beautifulsoup4 lxml rich cython setuptools

echo -e "${CYAN}[*] Menginstall Playwright Chromium...${NC}"
playwright install chromium
playwright install-deps chromium

echo -e "${GREEN}[+] Instalasi Selesai!${NC}"
echo -e "${CYAN}[*] Jalankan tools dengan: source venv/bin/activate && python3 run.py <target>${NC}"
