#!/usr/bin/env bash

# 1. Actualizaciones de APT (Sistema, Seguridad Y REPOSITORIOS DE TERCEROS como VS Code)
# Simulamos una actualización real en modo texto, que lista absolutamente todo de forma local
if command -v apt-get &> /dev/null; then
    # Filtramos la línea final que dice cuántos paquetes van a ser instalados/actualizados
    # Ej: "Inst code ..." -> Contamos cuántas líneas empiezan con 'Inst '
    updates_apt=$(apt-get -s upgrade 2>/dev/null | grep -E "^Inst " | wc -l)
else
    updates_apt=0
fi
[[ -z "$updates_apt" || ! "$updates_apt" =~ ^[0-9]+$ ]] && updates_apt=0

# 2. Actualizaciones de Flatpak (Filtrado estricto para evitar runtimes invisibles)
updates_flatpak=0
if command -v flatpak &> /dev/null; then
    # Contamos solo las aplicaciones reales listas para actualizar, no librerías de remolque
    updates_flatpak=$(flatpak remote-ls --updates --columns=application 2>/dev/null | wc -l)
fi
[[ -z "$updates_flatpak" || ! "$updates_flatpak" =~ ^[0-9]+$ ]] && updates_flatpak=0

# 3. Actualizaciones de Applets / Spices de Cinnamon
updates_spices=0
CACHE_SPICES="$HOME/.local/share/cinnamon/spices_packages"
if [ -f "$CACHE_SPICES" ]; then
    updates_spices=$(grep -c '"update-available": true' "$CACHE_SPICES" 2>/dev/null)
fi
[[ -z "$updates_spices" || ! "$updates_spices" =~ ^[0-9]+$ ]] && updates_spices=0

# Suma total
total=$((updates_apt + updates_flatpak + updates_spices))

# Salida para Polybar
if [ "$total" -gt 0 ]; then
    echo " ↻ $total "
else
    echo " ✓ ok "
fi
