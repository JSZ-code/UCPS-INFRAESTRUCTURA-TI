#!/bin/bash
empresa="Compucenter"
orden="${1:-}"
if [ -z "$orden" ]; then
    printf "Uso: %s CODIGO_ORDEN\n" "$0" >&2
    exit 1
fi
printf "Empresa: %s\n" "$empresa"
printf "Orden: %s\n" "$orden"
printf "Fecha: %s\n" "$(date '+%Y-%m-%d %H:%M:%S')"
printf "Sistema: %s\n" "$(uname -s)"
