# Bitácora semana 04 sesión 07 — A01

## Identificación
- Código de estudiante: UCPS_Mod04_2026_JSZ
- Entorno: Ubuntu 24.04 sobre WSL2, laptop Lenovo, usuario jsz-lnx, equipo JSZ-LNX.
- Fecha: 30/12/2026.
- Estado: laboratorio ejecutado.
- Ruta real: /home/jsz-lnx/ucps-s04-A01.
- Alcance: práctica propia desarrollada según el enunciado de Canvas (permisos rwx, números y letras, usuarios y grupos). La estructura de esta bitácora sigue el esquema de las bitácoras anteriores; no se ha contrastado con la plantilla original de la sesión.

## Comandos y resultados

### 1. Identidad y permisos iniciales (PERMISOS-01 y 02)
```text
whoami
jsz-lnx
hostname
JSZ-LNX
id
uid=1000(jsz-lnx) gid=1000(jsz-lnx) groups=1000(jsz-lnx),4(adm),24(cdrom),27(sudo),30(dip),46(plugdev),100(users)
umask
0022
ls -ld "$HOME"
drwxr-x--- ... jsz-lnx jsz-lnx ... /home/jsz-lnx

mkdir "$HOME/ucps-s04-A01"
cd "$HOME/ucps-s04-A01"
mkdir docs compartido scripts
printf 'Inventario de prueba UCPS\n' > docs/inventario.txt
pwd
/home/jsz-lnx/ucps-s04-A01
ls -ld docs compartido scripts
drwxr-xr-x ... jsz-lnx jsz-lnx ... compartido
drwxr-xr-x ... jsz-lnx jsz-lnx ... docs
drwxr-xr-x ... jsz-lnx jsz-lnx ... scripts
stat -c '%a %A %U %G %n' docs/inventario.txt
644 -rw-r--r-- jsz-lnx jsz-lnx docs/inventario.txt
```

Los directorios se crearon con 755 y el inventario con 644 (26 bytes), coherente con umask 0022. La carpeta personal tiene 750 y no fue modificada.

### 2. Notación numérica (PERMISOS-03)
```text
chmod 600 docs/inventario.txt
ls -l docs/inventario.txt
-rw------- ... docs/inventario.txt
chmod 640 docs/inventario.txt
ls -l docs/inventario.txt
-rw-r----- ... docs/inventario.txt
chmod 660 docs/inventario.txt
ls -l docs/inventario.txt
-rw-rw---- ... docs/inventario.txt
chmod 644 docs/inventario.txt
ls -l docs/inventario.txt
-rw-r--r-- ... docs/inventario.txt
```

### 3. Notación simbólica (PERMISOS-04)
```text
chmod g+w docs/inventario.txt
ls -l docs/inventario.txt
-rw-rw-r-- ... docs/inventario.txt
chmod o-r docs/inventario.txt
ls -l docs/inventario.txt
-rw-rw---- ... docs/inventario.txt
chmod u=rw,g=r,o= docs/inventario.txt
stat -c '%a %A %U %G %n' docs/inventario.txt
640 -rw-r----- jsz-lnx jsz-lnx docs/inventario.txt
```

### 4. Prueba del permiso de ejecución (PERMISOS-05)
```text
printf '#!/bin/bash\necho "Script UCPS ejecutado correctamente"\n' > scripts/verificar.sh
chmod 644 scripts/verificar.sh
./scripts/verificar.sh
-bash: ./scripts/verificar.sh: Permission denied
chmod u+x scripts/verificar.sh
./scripts/verificar.sh
Script UCPS ejecutado correctamente
chmod 750 scripts/verificar.sh
stat -c '%a %A %U %G %n' scripts/verificar.sh
750 -rwxr-x--- jsz-lnx jsz-lnx scripts/verificar.sh
./scripts/verificar.sh
Script UCPS ejecutado correctamente
```

Las operaciones chmod, mkdir y printf con redirección no mostraron texto; se comprobaron mediante ls, stat y ejecución directa. Las abreviaciones (...) omiten únicamente metadatos de ls.

## Reto y explicación
- Mi propuesta: retirar y otorgar permisos mediante números y letras, verificando sus efectos con ls y stat; comprobar también la ejecución directa de un script.
- Resultado observado: los cuatro permisos numéricos y los cambios simbólicos coincidieron con lo previsto. El script recibió Permission denied con 644 y se ejecutó con 744 y 750.
- Explicación: r=4, w=2, x=1. Cada dígito representa propietario, grupo u otros. El símbolo + agrega, - retira y = fija permisos exactos. Un archivo de código sin x todavía puede ser leído por un intérprete si hay permiso de lectura; aquí probé su ejecución directa.

## Cierre
- Qué aprendí: diferenciar los tres sujetos y asignar permisos mínimos adecuados a cada uno.
- Duda o error y cómo lo revisé: el primer intento de ejecutar id y umask fue en PowerShell. Ingresé a Ubuntu con wsl -d Ubuntu-24.04; el rechazo del script sin x fue una prueba intencional.
- Qué quedó pendiente: revisión docente y cotejo de la guía oficial no disponible.
- Enlace: https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI/blob/main/bitacora-s04-s07-A01.md
