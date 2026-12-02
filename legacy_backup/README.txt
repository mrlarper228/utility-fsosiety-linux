====================================================================
  fsosiety mod by mr.larper — ИНСТРУКЦИЯ ДЛЯ ВСЕХ ДИСТРИБУТИВОВ LINUX
====================================================================

1. ЧТО НАХОДИТСЯ В ПАПКЕ И КУДА ЗАХОДИТЬ
--------------------------------------------------------------------
- start.sh                     : универсальный скрипт запуска под любой Linux
                                 (автоматически создаёт .venv, подхватывает системный
                                 pygame или ставит через pip, настраивает X11/Wayland)
- build_linux.sh               : скрипт сборки одного исполняемого файла под Linux
- fsosiety_mod_by_mr_larper.py : основной файл утилиты
- api_keys.example.json        : шаблон для API-ключей
- api_keys.json                : рабочий файл для твоих ключей (вписывать сюда!)
- CONFIGURATION/CONFIGURATION.txt : справка по ключам и дополнительным утилитам
- requirements.txt             : список Python-зависимостей (dnspython, requests)


2. УСТАНОВКА СИСТЕМНЫХ ПАКЕТОВ ПОД ТВОЙ ДИСТРИБУТИВ LINUX
--------------------------------------------------------------------
Открой терминал и выполни команду для своего дистрибутива:

[Arch Linux / Manjaro / EndeavourOS / Garuda / Artix]
  sudo pacman -Syu --needed python python-pip python-pygame sdl2 sdl2_image sdl2_mixer sdl2_ttf

[Debian / Ubuntu / Linux Mint / Kali Linux / Pop!_OS]
  sudo apt update && sudo apt install -y python3 python3-venv python3-pip python3-pygame libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev libsdl2-ttf-dev

[Fedora / RHEL / Nobara / AlmaLinux / Rocky]
  sudo dnf install -y python3 python3-pip python3-pygame SDL2 SDL2_image SDL2_mixer SDL2_ttf

[openSUSE Tumbleweed / Leap]
  sudo zypper install -y python3 python3-pip python3-pygame libSDL2-2_0-0 libSDL2_image-2_0-0 libSDL2_mixer-2_0-0 libSDL2_ttf-2_0-0

[Void Linux]
  sudo xbps-install -Sy python3 python3-pip python3-pygame SDL2 SDL2_image SDL2_mixer SDL2_ttf

[Alpine Linux]
  sudo apk add python3 py3-pip py3-pygame sdl2 sdl2_image sdl2_mixer sdl2_ttf


3. ПОШАГОВЫЙ ЗАПУСК УТИЛИТЫ
--------------------------------------------------------------------
Шаг 1. Перейди в папку с программой в терминале:
  cd /путь/к/папке/fsosiety_mod_by_mr_larper_LINUX

Шаг 2. Выдай права на выполнение скриптам запуска и сборки:
  chmod +x start.sh build_linux.sh

Шаг 3. (По желанию) Впиши свои API-ключи в файл api_keys.json:
  nano api_keys.json
  (поддерживаются: virustotal, abstract, abuseipdb, urlscan, numverify)

Шаг 4. Запусти программу:
  ./start.sh


4. СОВМЕСТИМОСТЬ С ОКРУЖЕНИЯМИ РАБОЧЕГО СТОЛА (DE / WM)
--------------------------------------------------------------------
Скрипт start.sh автоматически определяет графическую сессию и работает в:
- KDE Plasma (X11 и Wayland)
- GNOME (X11 и Wayland)
- XFCE, Cinnamon, MATE, LXQt, Budgie
- Hyprland, Sway, i3, bspwm, dwm, AwesomeWM

Если на чистом Wayland (без XWayland) окно не открывается, запусти так:
  SDL_VIDEODRIVER=wayland ./start.sh


5. ДОПОЛНИТЕЛЬНЫЕ ИНСТРУМЕНТЫ (ОПЦИОНАЛЬНО)
--------------------------------------------------------------------
- Для модуля "Traffic Analysis" (сниффинг пакетов через scapy):
    .venv/bin/python -m pip install scapy
    sudo setcap cap_net_raw,cap_net_admin=eip "$(readlink -f .venv/bin/python)"
  (или запускай через: sudo -E ./start.sh)

- Для модуля "Brute WiFi" (взлом WPA handshake):
    Установи aircrack-ng или hashcat через пакетный менеджер:
    Arch  : sudo pacman -S aircrack-ng hashcat
    Debian: sudo apt install aircrack-ng hashcat
    Fedora: sudo dnf install aircrack-ng hashcat


6. СБОРКА АВТОНОМНОГО БИНАРНОГО ФАЙЛА ПОД LINUX (ОПЦИОНАЛЬНО)
--------------------------------------------------------------------
После первого успешного запуска ./start.sh выполни:
  ./build_linux.sh
В папке появится готовый исполняемый файл: ./fsosiety_mod_by_mr_larper_linux


7. УПРАВЛЕНИЕ В ИНТЕРФЕЙСЕ
--------------------------------------------------------------------
- TAB           : переключение панелей (СЕТЬ / OSINT / УТИЛИТЫ)
- ВВЕРХ / ВНИЗ  : выбор инструмента
- ENTER         : запуск инструмента
- F             : настройки (Тема, Язык: English / Русский / Українська, Авторы)
- ESC           : назад / выход
====================================================================
