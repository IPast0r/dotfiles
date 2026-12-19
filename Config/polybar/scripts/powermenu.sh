#!/usr/bin/env bash

# Opciones
echo -e "Apagar\nReiniciar\nSuspender" | rofi -dmenu -p "Sistema:" | case "$(cat)" in
    *Apagar) systemctl poweroff ;;
    *Reiniciar) systemctl reboot ;;
    *Suspender) systemctl suspend ;;
esac

