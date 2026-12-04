#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ ! -x ".venv/bin/python" ]; then
    echo "[ERROR] Run ./start.sh first to set up .venv."
    exit 1
fi

echo "[1/2] Installing PyInstaller..."
.venv/bin/python -m pip install --upgrade pip setuptools wheel pyinstaller

echo "[2/2] Compiling Linux binary with functions, runtime, and locales..."
.venv/bin/python -m PyInstaller --noconfirm --clean --onefile --add-data "functions:functions" --add-data "runtime.py:." --add-data "locales.py:." --add-data "api_keys.json:." --hidden-import "functions.app_core" --hidden-import "functions.console_helpers" --hidden-import "functions.tool_nmap_audit" --hidden-import "functions.user_prefs" --hidden-import "functions.ui_buttons" --add-data "aliases.json:." --add-data "user_prefs.json:." --add-data "command_history.json:." --name "fsosiety_mod_by_mr_larper_linux" main.py
cp -f "dist/fsosiety_mod_by_mr_larper_linux" "./fsosiety_mod_by_mr_larper_linux"
chmod +x "./fsosiety_mod_by_mr_larper_linux"
echo "[OK] Compiled: ./fsosiety_mod_by_mr_larper_linux"
