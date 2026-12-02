#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=================================================="
echo "  fsosiety mod by mr.larper — Universal Linux"
echo "=================================================="

# 1. Check Python 3
if ! command -v python3 >/dev/null 2>&1; then
    echo "[ERROR] python3 не найден в системе!"
    echo "Установите Python 3 для вашего дистрибутива:"
    echo "  Arch / Manjaro / EndeavourOS : sudo pacman -Syu python python-pip python-pygame"
    echo "  Debian / Ubuntu / Mint / Kali: sudo apt update && sudo apt install -y python3 python3-venv python3-pip python3-pygame"
    echo "  Fedora / RHEL / Nobara       : sudo dnf install -y python3 python3-pip python3-pygame"
    echo "  openSUSE                     : sudo zypper install -y python3 python3-pip python3-pygame"
    echo "  Void Linux                   : sudo xbps-install -Sy python3 python3-pip python3-pygame"
    echo "  Alpine Linux                 : sudo apk add python3 py3-pip py3-pygame"
    exit 1
fi

# 2. Wayland / X11 SDL compatibility for all DE & WM (KDE, GNOME, XFCE, Hyprland, Sway, i3)
if [ -n "${WAYLAND_DISPLAY:-}" ] && [ -z "${SDL_VIDEODRIVER:-}" ]; then
    # XWayland is most reliable across all pygame / SDL2 builds; fallback to wayland if needed
    if [ -n "${DISPLAY:-}" ]; then
        export SDL_VIDEODRIVER="x11"
    else
        export SDL_VIDEODRIVER="wayland"
    fi
fi

# 3. Create .venv with --system-site-packages so distro python-pygame works seamlessly on Arch/Fedora/Debian
if [ ! -x ".venv/bin/python" ]; then
    echo "[1/3] Создаём виртуальное окружение .venv..."
    if ! python3 -m venv --system-site-packages .venv 2>/dev/null; then
        echo "[!] Не удалось создать venv. Установите пакет python3-venv (Debian/Ubuntu) или проверьте установку python."
        exit 1
    fi
fi

echo "[2/3] Проверяем и устанавливаем зависимости..."
.venv/bin/python -m pip install --upgrade pip setuptools wheel >/dev/null 2>&1 || true
.venv/bin/python -m pip install -r requirements.txt >/dev/null 2>&1 || .venv/bin/python -m pip install -r requirements.txt

# Check if pygame (or pygame-ce) is already available via system packages or pip; if not, install via pip
if ! .venv/bin/python -c "import pygame" >/dev/null 2>&1; then
    echo "[*] Устанавливаем pygame-ce..."
    if ! .venv/bin/python -m pip install pygame-ce >/dev/null 2>&1; then
        .venv/bin/python -m pip install pygame || {
            echo "[ERROR] Не удалось установить pygame автоматически."
            echo "Установите системный пакет для вашего дистрибутива и запустите ./start.sh снова:"
            echo "  Arch / Manjaro : sudo pacman -S python-pygame"
            echo "  Debian / Ubuntu: sudo apt install python3-pygame"
            echo "  Fedora         : sudo dnf install python3-pygame"
            echo "  openSUSE       : sudo zypper install python3-pygame"
            exit 1
        }
    fi
fi

echo "[3/3] Запуск fsosiety mod by mr.larper..."
exec .venv/bin/python "fsosiety_mod_by_mr_larper.py"
