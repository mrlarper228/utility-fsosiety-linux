#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if ! command -v python3 >/dev/null 2>&1; then
    echo "[ERROR] python3 not found!"
    echo "Установите Python 3 для вашего дистрибутива:"
    echo "  Ubuntu / Debian / Mint / Kali : sudo apt update && sudo apt install -y python3 python3-venv python3-pip python3-pygame"
    echo "  Arch / Manjaro / EndeavourOS  : sudo pacman -Syu python python-pip python-pygame"
    echo "  Fedora / RHEL / Nobara        : sudo dnf install -y python3 python3-pip python3-pygame"
    echo "  openSUSE                      : sudo zypper install -y python3 python3-pip python3-pygame"
    exit 1
fi

if [ -n "${WAYLAND_DISPLAY:-}" ] && [ -z "${SDL_VIDEODRIVER:-}" ]; then
    if [ -n "${DISPLAY:-}" ]; then
        export SDL_VIDEODRIVER="x11"
    else
        export SDL_VIDEODRIVER="wayland"
    fi
fi

if [ ! -x ".venv/bin/python" ]; then
    echo "[1/4] Creating virtual environment .venv..."
    python3 -m venv --system-site-packages .venv || python3 -m venv .venv
fi

echo "[2/4] Upgrading pip, setuptools, wheel..."
.venv/bin/python -m pip install --upgrade pip setuptools wheel >/dev/null 2>&1 || true

echo "[3/4] Installing all dependencies from requirements.txt..."
.venv/bin/python -m pip install -r requirements.txt || .venv/bin/python -m pip install --break-system-packages -r requirements.txt

if ! .venv/bin/python -c "import pygame" >/dev/null 2>&1; then
    echo "[*] Installing pygame-ce..."
    .venv/bin/python -m pip install pygame-ce || .venv/bin/python -m pip install --break-system-packages pygame-ce || .venv/bin/python -m pip install pygame || true
fi

echo "[4/4] Launching fsosiety mod by mr.larper..."
export PYTHONPATH="$SCRIPT_DIR${PYTHONPATH:+:$PYTHONPATH}"
exec .venv/bin/python "$SCRIPT_DIR/main.py"
