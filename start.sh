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
    echo "[1/3] Creating .venv (--system-site-packages)..."
    python3 -m venv --system-site-packages .venv
fi

echo "[2/3] Installing dependencies..."
.venv/bin/python -m pip install --upgrade pip setuptools wheel >/dev/null 2>&1 || true
.venv/bin/python -m pip install -r requirements.txt

if ! .venv/bin/python -c "import pygame" >/dev/null 2>&1; then
    .venv/bin/python -m pip install pygame-ce || .venv/bin/python -m pip install pygame
fi

echo "[3/3] Launching fsosiety mod by mr.larper..."
export PYTHONPATH="$SCRIPT_DIR${PYTHONPATH:+:$PYTHONPATH}"
exec .venv/bin/python "$SCRIPT_DIR/main.py"
