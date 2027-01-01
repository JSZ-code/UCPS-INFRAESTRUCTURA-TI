# Semana 06 Sesión 11 - Bash

Código: A01
Estudiante: Jose Sayra Zeballos
Entorno: Ubuntu 24.04 / WSL2
Usuario: jsz-lnx
Bash: 5.2.21
Ruta: /home/jsz-lnx/UCPS-INFRAESTRUCTURA-TI/semana06-A01
Rama Git: main
Fecha: 01/01/2027

## 1. Crear el archivo y preparar el espacio

### Antes y predicción
Espero crear un espacio independiente en el repositorio
sin modificar las prácticas anteriores.

### Comando y salida real
```bash
mkdir semana06-A01
cd semana06-A01
mkdir scripts reportes
pwd
ls -l
```

Se crearon scripts y reportes, con permisos 755,
propietario y grupo jsz-lnx. El repositorio fue
sincronizado mediante git pull --ff-only origin main.

### Después y explicación
mkdir creó los directorios y pwd permitió confirmar
la ruta absoluta de trabajo.

## 2. Explicar variables, read y printf

### Antes y predicción
Espero crear un script interactivo que solicite un código
de orden y genere un informe con cuatro campos.

### Comando y salida real
```bash
nano scripts/informe-interactivo.sh
cat -n scripts/informe-interactivo.sh
wc -l scripts/informe-interactivo.sh
ls -l scripts/informe-interactivo.sh
```

Se creó el programa original de ocho líneas, 248 bytes
y permisos iniciales 644.

### Después y explicación
empresa asigna una variable.
read -r -p solicita y captura el código de orden.
La sustitución de comandos obtiene fecha y sistema.
printf presenta los valores mediante formatos %s y \n.
Las comillas conservan los valores como argumentos.

## 3. Validar sintaxis y ejecutar

### Antes y predicción
Espero que la validación de sintaxis devuelva 0
y que la ejecución solicite una orden ficticia.

### Comando y salida real
```bash
bash -n scripts/informe-interactivo.sh
echo $?
bash scripts/informe-interactivo.sh
```

```text
0
Codigo de orden ficticio: CC601
Empresa: Compucenter
Orden: CC601
Fecha: 2027-01-01 14:15:01
Sistema: Linux
```

### Después y explicación
La sintaxis fue válida y la ejecución produjo
correctamente los cuatro campos solicitados.
bash -n no ejecuta el programa.

## 4. Comparar bash y ejecución directa

### Antes y predicción
Al agregar ejecución al propietario mediante chmod u+x,
espero poder ejecutar directamente el script.

### Comando y salida real
```bash
ls -l scripts/informe-interactivo.sh
chmod u+x scripts/informe-interactivo.sh
ls -l scripts/informe-interactivo.sh
./scripts/informe-interactivo.sh
```

Permisos iniciales: 644 (-rw-r--r--).
Permisos finales: 744 (-rwxr--r--).

```text
Empresa: Compucenter
Orden: CC601
Fecha: 2027-01-01 14:15:39
Sistema: Linux
```

### Después y explicación
bash archivo.sh invoca explícitamente el intérprete.
La ejecución directa requiere permiso de ejecución
y utiliza el intérprete indicado por el shebang.

## 5. Guardar el informe

### Antes y predicción
Espero redirigir las cuatro líneas de salida hacia
reportes/informe-s11.txt.

### Comando y salida real
```bash
bash scripts/informe-interactivo.sh > reportes/informe-s11.txt
cat reportes/informe-s11.txt
wc -l reportes/informe-s11.txt
ls -l reportes/informe-s11.txt
```

```text
Empresa: Compucenter
Orden: CC601
Fecha: 2027-01-01 14:16:07
Sistema: Linux
```

Resultado: cuatro líneas, 76 bytes y permisos 644.

### Después y explicación
La redirección > almacena la salida estándar en el
archivo. La pregunta interactiva no se incorpora
al informe.

## 6. Versionar desde Git

### Antes y predicción
Espero incorporar únicamente el script, informe
y bitácora correspondientes a la sesión 11.

### Comandos previstos
```bash
git status --short
git add -- scripts/informe-interactivo.sh reportes/informe-s11.txt bitacora-s06-s11-A01.md
git diff --cached
git commit -m "Crea informe interactivo Compucenter"
git push origin main
```

### Después y explicación
La publicación y el identificador del commit se
comprobarán al ejecutar los comandos.

## Cierre

- Ejercicios prácticos 1 a 5: ejecutados.
- Versionado: pendiente de confirmación.
- Ruta de automatización: no aplica en sesión 11.
- Marcador cron: no aplica.
- Limitación técnica: inicialmente se intentaron comandos
  Bash desde PowerShell 5.1; se corrigió ingresando a Ubuntu.
- Enlace de entrega: se comunicará después del commit.
