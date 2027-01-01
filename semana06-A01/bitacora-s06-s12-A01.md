# Semana 06 Sesión 12 - Bash y automatización

Código: A01
Estudiante: Jose Sayra Zeballos
Entorno: Ubuntu 24.04 / WSL2
Usuario: jsz-lnx
Bash: 5.2.21
Fecha: 01/01/2027
Rama Git: main
Caso: Compucenter

## 1. Explicar la condición del script

### Antes y predicción
Espero recibir un código de orden mediante un argumento,
sin solicitar datos de forma interactiva.

### Comandos y justificación

```bash
nano scripts/informe-auto.sh
```

Contenido implementado:

```bash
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
```

### Después y explicación
El script contiene 11 líneas. La expresión ${1:-}
obtiene el primer argumento o una cadena vacía.
La condición -z detecta una cadena vacía y evita
generar informes sin código de orden.

## 2. Probar sin argumento

### Antes y predicción
Espero que Bash valide la sintaxis y que el script
rechace una ejecución sin código de orden.

### Comandos y justificación

```bash
bash -n scripts/informe-auto.sh
echo $?
bash scripts/informe-auto.sh
echo $?
```

### Después y explicación

Salida real:

```text
0
Uso: scripts/informe-auto.sh CODIGO_ORDEN
1
```

El primer código 0 confirma una sintaxis válida.
El código 1 confirma el rechazo controlado.
La redirección >&2 envía el mensaje al flujo de errores.

## 3. Probar con argumento

### Antes y predicción
Espero obtener un informe de cuatro líneas para CC601.

### Comandos y justificación

```bash
bash scripts/informe-auto.sh CC601 > reportes/informe-s12.txt
echo $?
cat reportes/informe-s12.txt
wc -l reportes/informe-s12.txt
ls -l reportes/informe-s12.txt
```

### Después y explicación

Salida real:

```text
0
Empresa: Compucenter
Orden: CC601
Fecha: 2027-01-01 14:21:03
Sistema: Linux
4 reportes/informe-s12.txt
```

El informe tiene 76 bytes y cuatro líneas.
La ejecución terminó correctamente con código 0.
El operador > redirigió la salida estándar al archivo.

## 4. Interpretar los cinco campos de Cron

### Antes y predicción
Espero que una expresión con cinco asteriscos programe
una ejecución cada minuto.

### Comandos y justificación

```bash
command -v crontab
systemctl is-active cron
```

Salida real:

```text
/usr/bin/crontab
active
```

### Después y explicación

| Campo | Significado | Valor |
|---|---|---|
| 1 | Minuto | * |
| 2 | Hora | * |
| 3 | Día del mes | * |
| 4 | Mes | * |
| 5 | Día de la semana | * |

La expresión permite ejecutar la tarea cada minuto.
Cron estaba instalado y activo, por lo que no fue
necesario instalar paquetes ni modificar servicios.

## 5. Ejecutar Cron y obtener evidencia

### Antes y predicción
Espero generar informes automáticamente cada minuto
y conservar las salidas sucesivas en un archivo log.

### Comandos y justificación

```bash
crontab -e
```

Tarea programada:

```cron
* * * * * /bin/bash "$HOME/UCPS-INFRAESTRUCTURA-TI/semana06-A01/scripts/informe-auto.sh" CC601 >> "$HOME/UCPS-INFRAESTRUCTURA-TI/semana06-A01/reportes/cron-demo.log" 2>&1 # UCPS_S06_A01
```

```bash
crontab -l
sleep 125
cat reportes/cron-demo.log
wc -l reportes/cron-demo.log
```

### Después y explicación

Se observaron inicialmente dos ejecuciones:

- 2027-01-01 14:23:01
- 2027-01-01 14:24:01

El registro inicial contenía ocho líneas.

Cron ejecutó el script sin interacción del usuario.
El operador >> añadió cada informe sin sobrescribir
los anteriores. 2>&1 unificó la salida estándar
y la salida de errores en el registro.

No fue necesaria la alternativa manual porque
la automatización mediante Cron funcionó.

## 6. Retirar la tarea temporal

### Antes y predicción
Espero eliminar únicamente la tarea del laboratorio,
conservar el registro y mantener activo el servicio Cron.

### Comandos y justificación

```bash
crontab -e
crontab -l | grep -F '# UCPS_S06_A01'
ls -l reportes/cron-demo.log
cat reportes/cron-demo.log
wc -l reportes/cron-demo.log
sha256sum reportes/cron-demo.log
systemctl is-active cron
```

Se eliminó exclusivamente la línea marcada UCPS_S06_A01.

### Después y explicación

Resultado observado:

```text
PASS: tarea temporal retirada
16 reportes/cron-demo.log
active
```

El registro final tiene 304 bytes y cuatro informes.
Las ejecuciones reales fueron:

- 14:23:01
- 14:24:01
- 14:25:01
- 14:26:01

Se conservó la evidencia y se calculó su SHA-256.
El servicio Cron permaneció activo.

## 7. Control de versiones y entrega

### Antes y predicción
Espero registrar únicamente los archivos de la sesión 12
sin incluir archivos de actividades anteriores.

### Comandos y justificación

```bash
git add -- scripts/informe-auto.sh reportes/informe-s12.txt bitacora-s06-s12-A01.md
git add -f -- reportes/cron-demo.log
git diff --cached --check
git diff --cached --name-only
git commit -m "Completa automatizacion Bash y Cron Compucenter"
git push origin main
```

### Después y explicación

Se han generado los cuatro archivos de evidencia.
El resultado del commit y del push se verificará
mediante la salida de Git y el repositorio remoto.

## Cierre

- Práctica de Bash: ejecutada.
- Validación de argumentos: exitosa.
- Automatización: Cron real.
- Ejecuciones automáticas observadas: 4.
- Tarea temporal retirada: confirmado.
- Servicio Cron: activo.
- Evidencia: conservada.
- Limitación: prueba realizada en Ubuntu bajo WSL2
  mientras el entorno permanecía operativo.

Repositorio:
https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI
