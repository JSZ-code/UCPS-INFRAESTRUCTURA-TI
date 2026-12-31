# Bitácora semana 04 sesión 08 — A01

## Identificación
- Código de estudiante: UCPS_Mod04_2026_JSZ
- Entorno: Ubuntu 24.04 sobre WSL2, laptop Lenovo, usuario jsz-lnx, equipo JSZ-LNX.
- Fecha: 30/12/2026.
- Estado: laboratorio ejecutado.
- Ruta real: /home/jsz-lnx/ucps-s04-A01.
- Alcance: práctica propia desarrollada según el enunciado de Canvas (permisos rwx, números y letras, usuarios y grupos). La estructura de esta bitácora sigue el esquema de las bitácoras anteriores; no se ha contrastado con la plantilla original de la sesión.

## Comandos y resultados

### 1. Creación controlada de identidades (PERMISOS-06)
```text
sudo groupadd ucps_s04_ti
sudo useradd -r -M -s /usr/sbin/nologin -g ucps_s04_ti ucps_s04_lector
sudo useradd -r -M -U -s /usr/sbin/nologin ucps_s04_externo
getent group ucps_s04_ti
ucps_s04_ti:x:1001:
id ucps_s04_lector
uid=999(ucps_s04_lector) gid=1001(ucps_s04_ti) groups=1001(ucps_s04_ti)
id ucps_s04_externo
uid=997(ucps_s04_externo) gid=989(ucps_s04_externo) groups=989(ucps_s04_externo)
```

Creé dos cuentas de sistema sin directorio personal ni acceso interactivo. No les otorgué sudo.

### 2. Asignación de propietario y grupo (PERMISOS-07)
```text
LAB_ACCESO=$(mktemp -d /tmp/ucps-s04-A01.XXXXXX)
chmod 755 "$LAB_ACCESO"
cp docs/inventario.txt "$LAB_ACCESO/inventario.txt"
cp docs/inventario.txt "$LAB_ACCESO/propiedad.txt"
sudo chgrp ucps_s04_ti "$LAB_ACCESO/inventario.txt"
chmod 640 "$LAB_ACCESO/inventario.txt"
sudo chown ucps_s04_lector:ucps_s04_ti "$LAB_ACCESO/propiedad.txt"
ls -l "$LAB_ACCESO"
-rw-r----- ... jsz-lnx ucps_s04_ti ... inventario.txt
-rw-r----- ... ucps_s04_lector ucps_s04_ti ... propiedad.txt
```

Ruta observada: /tmp/ucps-s04-A01.Th5E1s. Conservé el home original en 750; el directorio temporal permite hacer las pruebas sin modificar su acceso.

### 3. Acceso efectivo al archivo (PERMISOS-08)
```text
cd "$LAB_ACCESO"
sudo -u ucps_s04_lector cat inventario.txt
Inventario de prueba UCPS
sudo -u ucps_s04_externo cat inventario.txt
cat: inventario.txt: Permission denied
sudo -u ucps_s04_lector sh -c 'echo "Prueba" >> inventario.txt'
sh: 1: cannot create inventario.txt: Permission denied
chmod g+w inventario.txt
sudo -u ucps_s04_lector sh -c 'echo "Registro autorizado por el grupo TI" >> inventario.txt'
cat inventario.txt
Inventario de prueba UCPS
Registro autorizado por el grupo TI
ls -l inventario.txt
-rw-rw---- ... jsz-lnx ucps_s04_ti 62 ... inventario.txt
chmod g-w inventario.txt
sudo -u ucps_s04_lector sh -c 'echo "Prueba" >> inventario.txt'
sh: 1: cannot create inventario.txt: Permission denied
stat -c '%a %A %U %G %n' inventario.txt
640 -rw-r----- jsz-lnx ucps_s04_ti inventario.txt
```

### 4. Propietario individual y permisos de directorio (PERMISOS-09)
```text
sudo -u ucps_s04_lector sh -c 'echo "Escritura del propietario autorizada" >> propiedad.txt'
sudo -u ucps_s04_lector cat propiedad.txt
Inventario de prueba UCPS
Escritura del propietario autorizada
sudo chgrp ucps_s04_ti "$LAB_ACCESO"
chmod 750 "$LAB_ACCESO"
sudo -u ucps_s04_lector ls "$LAB_ACCESO"
inventario.txt  propiedad.txt
sudo -u ucps_s04_externo ls "$LAB_ACCESO"
ls: cannot open directory '/tmp/ucps-s04-A01.Th5E1s': Permission denied
chmod g+w "$LAB_ACCESO"
sudo -u ucps_s04_lector touch "$LAB_ACCESO/registro-grupo.txt"
chmod g-w "$LAB_ACCESO"
sudo -u ucps_s04_lector touch "$LAB_ACCESO/prueba-denegada.txt"
touch: cannot touch '/tmp/ucps-s04-A01.Th5E1s/prueba-denegada.txt': Permission denied
ls -ld "$LAB_ACCESO"
drwxr-x--- ... jsz-lnx ucps_s04_ti ... /tmp/ucps-s04-A01.Th5E1s
ls -l "$LAB_ACCESO"
-rw-r----- ... jsz-lnx ucps_s04_ti 62 ... inventario.txt
-rw-r----- ... ucps_s04_lector ucps_s04_ti 63 ... propiedad.txt
-rw-r--r-- ... ucps_s04_lector ucps_s04_ti 0 ... registro-grupo.txt
```

Las acciones exitosas de creación y cambio de permisos no mostraron texto por sí solas; se verificaron por lectura, listado o stat. Las abreviaciones (...) omiten metadatos de ls.

## Reto y explicación
- Mi propuesta: separar un usuario del grupo y otro externo, asignar derechos de lectura y modificar derechos de escritura para comprobar el efecto real.
- Resultado: el grupo leyó el inventario con 640; el lector escribió cuando recibió 660 y volvió a ser rechazado al retornar a 640. El externo no pudo leer el inventario. El propietario de propiedad.txt escribió correctamente. El grupo listó el directorio 750, creó un archivo con 770 y no pudo crear otro al volver a 750; el externo no pudo listar.
- Explicación: el sistema considera la clase de propietario, grupo u otros para cada objeto. En directorios, r permite listar nombres, x permite atravesar, y w junto con x permite crear o eliminar entradas. Se aplicó el principio de mínimo privilegio.

## Cierre
- Qué aprendí: los permisos deben verificarse desde la identidad afectada, no solamente viendo ls -l.
- Duda o error y cómo lo revisé: las denegaciones fueron intencionales y sirven como evidencia de control de acceso.
- Qué quedó pendiente: cotejo de la guía original, revisión docente y limpieza opcional de las cuentas y del directorio temporal después de la evaluación. No se ejecutó limpieza.
- Enlace: https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI/blob/main/bitacora-s04-s08-A01.md
