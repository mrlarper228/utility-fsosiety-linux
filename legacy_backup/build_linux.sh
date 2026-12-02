#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ ! -x ".venv/bin/python" ]; then
    echo "[ERROR] Сначала запустите ./start.sh для подготовки окружения."
    exit 1
fi

echo "[1/2] Устанавливаем PyInstaller..."
.venv/bin/python -m pip install --upgrade pip setuptools wheel pyinstaller

echo "[2/2] Собираем автономный бинарник под Linux..."
.venv/bin/python -m PyInstaller --noconfirm --clean --onefile --name "fsosiety_mod_by_mr_larper_linux" "fsosiety_mod_by_mr_larper.py"
cp -f "dist/fsosiety_mod_by_mr_larper_linux" "./fsosiety_mod_by_mr_larper_linux"
chmod +x "./fsosiety_mod_by_mr_larper_linux"

echo "Готово! Бинарный файл создан: ./fsosiety_mod_by_mr_larper_linux"
