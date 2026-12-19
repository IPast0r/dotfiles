#!/bin/bash

config_file="/tmp/polybar_cava_config"
echo "
[general]
bars = 30
; Bajamos los decibelios para multiplicar la sensibilidad y que las 30 barras salten con ganas
sensitivity = 20

[output]
method = raw
data_format = ascii
ascii_max_range = 7
" > "$config_file"

# Traducir los niveles de audio con tus 30 columnas perfectas
cava -p "$config_file" | while read -r line; do
    echo "$line" | sed 's/;//g' | tr '01234567' ' .::|||||'
done

