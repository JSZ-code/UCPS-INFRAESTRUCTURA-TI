#!/bin/bash
empresa="Compucenter"
read -r -p "Codigo de orden ficticio: " orden
fecha="$(date '+%Y-%m-%d %H:%M:%S')"
printf "Empresa: %s\n" "$empresa"
printf "Orden: %s\n" "$orden"
printf "Fecha: %s\n" "$fecha"
printf "Sistema: %s\n" "$(uname -s)"
