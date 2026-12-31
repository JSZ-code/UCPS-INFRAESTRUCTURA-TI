# Bitácora semana 02 sesión 03

## Identificación
- Código de estudiante: UCPS_Mod04_2026_JSZ
- Entorno utilizado: Ubuntu 24.04 sobre WSL2, laptop Lenovo, usuario jsz-lnx, equipo JSZ-LNX.
- Estado: ejecutado el 30/12/2026.
- Ruta real de trabajo: /home/jsz-lnx/ucps-s02-intento2

## Comandos y resultados
Registro de la ejecución manual; las salidas sin texto se indican expresamente.

### Ejercicios 1–3: preparación, archivos y lectura
```text
Comandos:
cd ~
mkdir ucps-s02-intento2
cd ~/ucps-s02-intento2
mkdir docs archivo registros reportes
pwd
ls -l

Salida (ubicación y directorios):
/home/jsz-lnx/ucps-s02-intento2
archivo  docs  registros  reportes

Comandos (copia desde los materiales recuperados):
cp -i /mnt/c/z_JSZ/011226/UCPS_S02_20261201_201230/inventario.txt docs/
cp -i /mnt/c/z_JSZ/011226/UCPS_S02_20261201_201230/servicios.log registros/
cmp /mnt/c/z_JSZ/011226/UCPS_S02_20261201_201230/inventario.txt docs/inventario.txt
cmp /mnt/c/z_JSZ/011226/UCPS_S02_20261201_201230/servicios.log registros/servicios.log
ls -l docs registros
wc -l docs/inventario.txt registros/servicios.log
cat docs/inventario.txt

Salida observada:
cmp: sin salida de texto en ambas comparaciones.
inventario.txt: 77 bytes
servicios.log: 264 bytes
  3 docs/inventario.txt
  8 registros/servicios.log
 11 total
servidor archivos e inventario
router comunicacion
cajas venta y consulta
```

Utilicé los archivos originales de la práctica recuperados de Windows en vez de volver a escribirlos con nano. Al intentar copiar nuevamente el inventario respondí n a la pregunta de sobrescritura y conservé el archivo existente.

### Ejercicio 4: lectura y búsqueda interactiva
```text
Comando: less registros/servicios.log
Salida:
08:00 INFO caja01 inicio
08:05 ERROR caja01 sin_conexion
08:06 INFO caja02 inicio
08:10 WARN servidor espacio_bajo
08:12 ERROR caja02 inventario_no_disponible
08:15 INFO servidor respaldo_ok
08:18 error caja01 reintento_fallido
08:20 INFO router enlace_ok
Búsqueda: /ERROR, Enter; n para pasar a la siguiente coincidencia; q para salir.
Resultado: observé las dos coincidencias en mayúsculas resaltadas.
```

### Ejercicio 5: navegación
```text
Comandos:
pwd
cd docs
pwd
cd ..
pwd

Salida:
/home/jsz-lnx/ucps-s02-intento2
/home/jsz-lnx/ucps-s02-intento2/docs
/home/jsz-lnx/ucps-s02-intento2
cd no mostró texto.
```

### Ejercicios 6–8: copiar, renombrar y mover
```text
cp -i docs/inventario.txt docs/revision.txt
ls docs
Salida: inventario.txt  revision.txt

mv -i docs/revision.txt docs/informe.txt
ls docs
Salida: informe.txt  inventario.txt

mv -i docs/informe.txt archivo/informe.txt
ls docs
Salida: inventario.txt
ls archivo
Salida: informe.txt
cp y mv no mostraron texto.

sha256sum docs/inventario.txt archivo/informe.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  docs/inventario.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  archivo/informe.txt
```

### Ejercicios 9–10: eliminación controlada
```text
cp -i archivo/informe.txt docs/borrador.txt
ls docs
Salida: borrador.txt  inventario.txt
pwd
/home/jsz-lnx/ucps-s02-intento2
rm -i docs/borrador.txt
rm: remove regular file 'docs/borrador.txt'? y
ls docs
Salida: inventario.txt
ls archivo
Salida: informe.txt
sha256sum docs/inventario.txt archivo/informe.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  docs/inventario.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  archivo/informe.txt
```

## Reto y explicación
- Mi propuesta antes de ejecutar: copiar el inventario a nota.txt, renombrarlo a nota-revisada.txt y moverlo a archivo, conservando el original.
```text
cp -i docs/inventario.txt docs/nota.txt
ls docs
inventario.txt  nota.txt
mv -i docs/nota.txt docs/nota-revisada.txt
ls docs
inventario.txt  nota-revisada.txt
mv -i docs/nota-revisada.txt archivo/nota-revisada.txt
ls docs
inventario.txt
ls archivo
informe.txt  nota-revisada.txt
sha256sum docs/inventario.txt archivo/informe.txt archivo/nota-revisada.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  docs/inventario.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  archivo/informe.txt
118f521dde5eb697756500329f93311272dba68591736df3547f0a5991d452c9  archivo/nota-revisada.txt
```
- Resultado observado: nota-revisada.txt se encuentra en archivo; los tres archivos tienen el mismo SHA-256.
- Explicación: cp conserva el origen, mv modifica su nombre o ubicación; la igualdad del hash confirma que los contenidos coinciden.

## Cierre
- Qué aprendí: a organizar archivos, navegar, leer, copiar, mover y eliminar de forma controlada.
- Duda o error y cómo lo revisé: al salir y reabrir la consola, inicié en /mnt/c/WINDOWS/System32 y las rutas relativas fallaron. Regresé a la carpeta de práctica con cd y comprobé los archivos con cmp, ls y wc.
- Qué quedó pendiente: entrega del informe en Canvas y revisión docente.
- Enlace del archivo en GitHub: https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI/blob/main/bitacora-s02-s03.md

## Preguntas de la sesión
- Diferencia entre copiar y mover: copiar genera un archivo adicional y conserva el origen; mover cambia la ubicación o el nombre del archivo.
- Cómo salir de less: con q.
- Precaución que tomé con rm: comprobé la ruta con pwd, usé rm -i solamente sobre borrador.txt y respondí y; verifiqué que el inventario y el informe se conservaron.
