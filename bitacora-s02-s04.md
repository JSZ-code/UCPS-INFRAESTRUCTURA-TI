# Bitácora semana 02 sesión 04

## Identificación
- Código de estudiante: UCPS_Mod04_2026_JSZ
- Entorno utilizado: Ubuntu 24.04 sobre WSL2, laptop Lenovo, usuario jsz-lnx, equipo JSZ-LNX.
- Estado: ejecutado el 30/12/2026.
- Ruta real de trabajo: /home/jsz-lnx/ucps-s02-intento2

## Comandos y resultados
Registro de la ejecución manual; las salidas sin texto se indican expresamente.

### Ejercicios 11–13: búsqueda y localización
```text
grep "ERROR" registros/servicios.log
08:05 ERROR caja01 sin_conexion
08:12 ERROR caja02 inventario_no_disponible

grep -n "ERROR" registros/servicios.log
2:08:05 ERROR caja01 sin_conexion
5:08:12 ERROR caja02 inventario_no_disponible

grep -ni "ERROR" registros/servicios.log
2:08:05 ERROR caja01 sin_conexion
5:08:12 ERROR caja02 inventario_no_disponible
7:08:18 error caja01 reintento_fallido

find registros -type f -name "*.log"
registros/servicios.log
```

### Ejercicios 14–15: redirecciones
```text
grep -ni "ERROR" registros/servicios.log > reportes/errores.txt
cat reportes/errores.txt
2:08:05 ERROR caja01 sin_conexion
5:08:12 ERROR caja02 inventario_no_disponible
7:08:18 error caja01 reintento_fallido

printf "Revision de practica completada\n" >> reportes/errores.txt
cat reportes/errores.txt
2:08:05 ERROR caja01 sin_conexion
5:08:12 ERROR caja02 inventario_no_disponible
7:08:18 error caja01 reintento_fallido
Revision de practica completada

wc -l reportes/errores.txt
4 reportes/errores.txt
Los comandos con redirección no mostraron texto en la terminal.
```

### Ejercicios 16–17: tuberías y reporte
```text
grep -i "ERROR" registros/servicios.log | grep "caja01"
08:05 ERROR caja01 sin_conexion
08:18 error caja01 reintento_fallido

grep -i "ERROR" registros/servicios.log | grep "caja01" > reportes/caja01.txt
cat reportes/caja01.txt
08:05 ERROR caja01 sin_conexion
08:18 error caja01 reintento_fallido

wc -l reportes/caja01.txt reportes/errores.txt
2 reportes/caja01.txt
4 reportes/errores.txt
6 total

find docs archivo registros reportes -type f | sort
archivo/informe.txt
archivo/nota-revisada.txt
docs/inventario.txt
registros/servicios.log
reportes/caja01.txt
reportes/errores.txt

sha256sum docs/inventario.txt archivo/informe.txt archivo/nota-revisada.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  docs/inventario.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  archivo/informe.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  archivo/nota-revisada.txt
```

## Reto y explicación
- Mi propuesta antes de ejecutar: combinar grep -i "ERROR" con grep "caja01" mediante una tubería y guardar el resultado con >.
- Resultado observado: dos incidencias de caja01 guardadas en [caja01.txt](https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI/blob/main/caja01.txt).
- Explicación: el primer filtro reconoce ERROR y error; el segundo conserva únicamente las líneas de caja01. La redirección crea el reporte.

## Cierre
- Qué aprendí: a localizar archivos, filtrar registros, identificar líneas y construir reportes de incidencias.
- Duda o error y cómo lo revisé: la diferencia entre dos y tres coincidencias se explica porque grep distingue mayúsculas por defecto; -i permite incluir la línea 7 en minúsculas.
- Qué quedó pendiente: entrega del informe en Canvas y revisión docente.
- Enlace del archivo en GitHub: https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI/blob/main/bitacora-s02-s04.md

## Preguntas de la sesión
- Diferencia entre grep y find: grep busca texto dentro de los archivos; find localiza archivos o directorios según criterios.
- Qué hacen >, >> y la tubería |: > crea o reemplaza un archivo; >> agrega contenido al final; | envía la salida de un comando a la entrada del siguiente.
- Qué evidencia muestra el caso caja01 y qué no permite concluir: a las 08:05 se registró sin_conexion y a las 08:18 reintento_fallido. Son eventos del caso ficticio; no prueban la causa raíz, la duración total del incidente ni que se haya resuelto.
