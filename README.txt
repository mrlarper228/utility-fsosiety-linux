fsosiety mod by mr.larper — Linux Edition (Исправленная сборка)
==========================================================================

1. Подготовка системы и зависимости по дистрибутивам Linux:
   - Ubuntu / Debian / Linux Mint / Kali:
     sudo apt update
     sudo apt install -y python3 python3-venv python3-pip python3-pygame libsdl2-ttf-2.0-0
   - Arch / Manjaro / EndeavourOS:
     sudo pacman -Syu python python-pip python-pygame sdl2_ttf
   - Fedora / RHEL / Nobara:
     sudo dnf install -y python3 python3-pip python3-pygame SDL2_ttf
   - openSUSE:
     sudo zypper install -y python3 python3-pip python3-pygame libSDL2_ttf-2_0-0

2. Запуск программы в терминале:
   cd fsosiety_mod_by_mr_larper_LINUX
   chmod +x start.sh build_linux.sh
   ./start.sh

3. Сборка автономного бинарного файла под Linux:
   ./build_linux.sh
   Готовый бинарник появится в текущей папке: ./utility-fsosiety-linux

4. Где брать API-ключи и как их настраивать:
   Откройте файл api_keys.json (или задайте переменные окружения) и вставьте ваши ключи:
   - VirusTotal ("virustotal" / VT_API_KEY) — https://www.virustotal.com/gui/my-apikey
   - Abstract API Email ("abstract" / ABSTRACT_API_KEY) — https://app.abstractapi.com/api/email-validation/pricing
   - AbuseIPDB ("abuseipdb" / ABUSEIPDB_API_KEY) — https://www.abuseipdb.com/account/api
   - urlscan.io ("urlscan" / URLSCAN_API_KEY) — https://urlscan.io/user/profile/
   - NumVerify ("numverify" / NUMVERIFY_API_KEY) — https://numverify.com/dashboard

5. Управление в интерфейсе:
   - [F] — меню настроек (выбор темы RAINBOW / RED / BLUE / GREEN / YELLOW, языка, авторы)
   - [TAB] — переключение между панелями NETWORK, OSINT и UTILITIES
   - [СТРЕЛКИ] / [ENTER] / [ESC] — навигация, запуск и возврат
